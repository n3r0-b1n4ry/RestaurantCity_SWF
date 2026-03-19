package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1613")]
   public dynamic class ReadMessage extends MovieClip
   {
      
      public var mc_reply:ReplyMessage;
      
      public var mc_sender:UserNameContainer;
      
      public var mc_messageIcon:WriteMessageIcon;
      
      public var mc_item:GiftMessageContainer;
      
      public var mc_avatar:AvatarContainer;
      
      public var tf_itemAdded:TextField;
      
      public var mc_cancel:ButtonCancel;
      
      public var tf_date:TextField;
      
      public var tf_title:TextField;
      
      public var mc_delete:ButtonDelete;
      
      public var tf_message:TextField;
      
      public function ReadMessage()
      {
         super();
      }
   }
}

