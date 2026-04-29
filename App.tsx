import { useState } from 'react';
import { StyleSheet, View, Button, SafeAreaView, TextInput } from 'react-native';
import { NativeChatView } from './modules/nativechat';

const INITIAL_DATA =[
  { id: '1', text: 'Привет! Это нативный список.', isExpanded: false },
  { 
    id: '2', 
    text: 'Ахуеть!\n\nЛаяут анимации в 60 фпс\n\n минуя движок Yoga !!!', 
    isExpanded: false 
  },
  { id: '3', text: 'Короткое сообщение', isExpanded: false },
];

export default function App() {
  const [messages, setMessages] = useState(INITIAL_DATA);
  const [message, setMessage] = useState('')

  // Обработка клика: меняем стейт в JS, он улетает в Swift
  const handlePress = (event: any) => {
    const id = event.nativeEvent.id;
    setMessages((prev) =>
      prev.map((msg) =>
        msg.id === id ? { ...msg, isExpanded: !msg.isExpanded } : msg
      )
    );
  };

  const addMessage = () => {
    setMessages((prev) =>[
      ...prev,
      { 
        id: Date.now().toString(), 
        text: 'Новое сообщение!\n\n' + Math.random(), 
        isExpanded: false 
      }
    ]);
  };

  return (
    <View style={styles.container}>
      <NativeChatView
        style={styles.chatList}
        data={messages}
        onMessagePress={handlePress}
      />    
      <Button title="Добавить сообщение" onPress={addMessage} />
      </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: '#f0f0f0', paddingBottom: 28 },
  chatList: { flex: 1, width: '100%' },
});