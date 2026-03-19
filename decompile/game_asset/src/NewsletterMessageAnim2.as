package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1506")]
   public dynamic class NewsletterMessageAnim2 extends MovieClip
   {
      
      public var mc_content:NewsletterMessage2;
      
      public function NewsletterMessageAnim2()
      {
         super();
         addFrameScript(7,frame8);
      }
      
      internal function frame8() : *
      {
         stop();
      }
   }
}

