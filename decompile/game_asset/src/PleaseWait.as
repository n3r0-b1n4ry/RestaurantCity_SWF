package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1699")]
   public dynamic class PleaseWait extends MovieClip
   {
      
      public var mc_content:PleaseWaitAsset;
      
      public function PleaseWait()
      {
         super();
         addFrameScript(19,frame20);
      }
      
      internal function frame20() : *
      {
         stop();
      }
   }
}

