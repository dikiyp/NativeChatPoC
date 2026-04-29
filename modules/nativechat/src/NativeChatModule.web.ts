import { registerWebModule, NativeModule } from 'expo';

import { ChangeEventPayload } from './NativeChat.types';

type NativeChatModuleEvents = {
  onChange: (params: ChangeEventPayload) => void;
}

class NativeChatModule extends NativeModule<NativeChatModuleEvents> {
  PI = Math.PI;
  async setValueAsync(value: string): Promise<void> {
    this.emit('onChange', { value });
  }
  hello() {
    return 'Hello world! 👋';
  }
};

export default registerWebModule(NativeChatModule, 'NativeChatModule');
