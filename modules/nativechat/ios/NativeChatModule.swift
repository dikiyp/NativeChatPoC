import ExpoModulesCore

struct MessageRecord: Record {
  @Field var id: String = ""
  @Field var text: String = ""
  @Field var isExpanded: Bool = false
}

public class NativeChatModule: Module {
 public func definition() -> ModuleDefinition {
    Name("NativeChat")

    View(NativeChatView.self) {
      Events("onMessagePress")

      Prop("data") {
       (view: NativeChatView, data: [MessageRecord]) in view.updateData(records: data)
      }
    }
 }
}
