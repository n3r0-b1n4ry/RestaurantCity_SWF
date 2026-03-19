package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2214")]
   public dynamic class MessageContainer extends MovieClip
   {
      
      public var tf_name:TextField;
      
      public var tf_date:TextField;
      
      public var mc_daysLeft:DeleteTimer;
      
      public var mc_icon:MovieClip;
      
      public function MessageContainer()
      {
         super();
      }
   }
}

