import UIKit
import ExpoModulesCore

struct MessageModel: Hashable {
    let id: String
    let text: String
    var isExpanded: Bool
    
    static func == (lhs: MessageModel, rhs: MessageModel) -> Bool {
        return lhs.id == rhs.id
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

class NativeChatView: ExpoView, UICollectionViewDelegate {
    let onMessagePress = EventDispatcher()
    
    var collectionView: UICollectionView!
    var dataSource: UICollectionViewDiffableDataSource<Int, MessageModel>!
    var currentMessages: [MessageModel] = []
    
    required init(appContext: AppContext? = nil) {
        super.init(appContext: appContext)
        setupCollectionView()
        setupDataSource()
    }
    
    private func setupCollectionView() {
        let layout = UICollectionViewFlowLayout()
        layout.estimatedItemSize = CGSize(width: UIScreen.main.bounds.width, height: 50)
        layout.minimumLineSpacing = 8
        
        collectionView = UICollectionView(frame: bounds, collectionViewLayout: layout)
        collectionView.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        collectionView.backgroundColor = .clear
        collectionView.delegate = self
        collectionView.register(ChatCell.self, forCellWithReuseIdentifier: "ChatCell")
        collectionView.contentInset = UIEdgeInsets(top: 16, left: 0, bottom: 16, right: 0)
        
        addSubview(collectionView)
    }
    
    private func setupDataSource() {
        dataSource = UICollectionViewDiffableDataSource<Int, MessageModel>(collectionView: collectionView) {
            (collectionView, indexPath, message) -> UICollectionViewCell? in
            let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ChatCell", for: indexPath) as! ChatCell
            cell.configure(with: message.text, isExpanded: message.isExpanded)
            return cell
        }
    }
    
    func updateData(records:[MessageRecord]) {
        let isNewMessageAdded = records.count > currentMessages.count
        currentMessages = records.map { MessageModel(id: $0.id, text: $0.text, isExpanded: $0.isExpanded) }
        
        var snapshot = NSDiffableDataSourceSnapshot<Int, MessageModel>()
        snapshot.appendSections([0])
        snapshot.appendItems(currentMessages)
        
        dataSource.apply(snapshot, animatingDifferences: true)
        
        if isNewMessageAdded && !self.currentMessages.isEmpty {
            let lastIndex = self.currentMessages.count - 1
            let indexPath = IndexPath(row: lastIndex, section: 0)
            
            self.collectionView.layoutIfNeeded()
            
            UIView.animate(withDuration: 0.5, delay: 0, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.5, options: [.allowUserInteraction, .curveEaseInOut]) {
                self.collectionView.scrollToItem(at: indexPath, at: .bottom, animated: false)
            }
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        var message = currentMessages[indexPath.row]
        message.isExpanded.toggle()
        currentMessages[indexPath.row] = message
        
        guard let cell = collectionView.cellForItem(at: indexPath) as? ChatCell else { return }
        
        onMessagePress(["id": message.id])
        
        cell.toggleExpanded(isExpanded: message.isExpanded)
        
        UIView.animate(withDuration: 0.5, delay: 0, usingSpringWithDamping: 0.75, initialSpringVelocity: 0.5, options: [.allowUserInteraction]) {
            cell.layoutIfNeeded() 
            collectionView.performBatchUpdates(nil, completion: nil)
        }
    }
}