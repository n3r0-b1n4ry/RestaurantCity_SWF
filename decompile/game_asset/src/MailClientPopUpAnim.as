package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol2219")]
   public dynamic class MailClientPopUpAnim extends MovieClip
   {
      
      public var mc_content:MailClient;
      
      public function MailClientPopUpAnim()
      {
         super();
         addFrameScript(6,frame7);
      }
      
      internal function frame7() : *
      {
         stop();
      }
   }
}

