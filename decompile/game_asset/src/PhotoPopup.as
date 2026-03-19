package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1545")]
   public dynamic class PhotoPopup extends MovieClip
   {
      
      public var tf_addCaptionLink:TextField;
      
      public var tf_caption:TextField;
      
      public var mc_cancel:ButtonCancel;
      
      public var mc_tickBox:TickBoxButton;
      
      public var mc_photo:PhotoContainer;
      
      public var tf_title:TextField;
      
      public var tf_message:TextField;
      
      public var mc_tick:ButtonOk;
      
      public var tf_link:TextField;
      
      public var mc_roomPhoto:ButtonRoomPhoto;
      
      public var mc_screenPhoto:ButtonScreenPhoto;
      
      public function PhotoPopup()
      {
         super();
      }
   }
}

