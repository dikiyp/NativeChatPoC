import { NativeModule, requireNativeModule } from 'expo';

import { NativeChatModuleEvents } from './NativeChat.types';

declare class NativeChatModule extends NativeModule<NativeChatModuleEvents> {
  PI: number;
  hello(): string;
  setValueAsync(value: string): Promise<void>;
}

// This call loads the native module object from the JSI.
export default requireNativeModule<NativeChatModule>('NativeChat');
