import * as React from 'react';

import { NativeChatViewProps } from './NativeChat.types';

export default function NativeChatView(props: NativeChatViewProps) {
  return (
    <div>
      <iframe
        style={{ flex: 1 }}
        src={props.url}
        onLoad={() => props.onLoad({ nativeEvent: { url: props.url } })}
      />
    </div>
  );
}
