import React from "react";
import { Composition } from "remotion";
import { Episode, ShotStill, totalFrames } from "./ep1/Episode";
import { LongEpisode, longFrames } from "./ep1/Long";
import { Episode as Episode2, ShotStill as ShotStill2, totalFrames as totalFrames2 } from "./ep2/Episode";
import { Episode as Episode4, ShotStill as ShotStill4, totalFrames as totalFrames4 } from "./ep4/Episode";
import { Episode as Episode5, ShotStill as ShotStill5, LineupStill, PropSheetStill, LeadsCloseupStill, totalFrames as totalFrames5 } from "./ep5/Episode";

export const Root: React.FC = () => (
  <>
    <Composition id="Short" component={Episode} width={1080} height={1920} fps={30} durationInFrames={totalFrames(30)} defaultProps={{ captions: true, music: true }} />
    <Composition id="Long" component={LongEpisode} width={1920} height={1080} fps={30} durationInFrames={longFrames(30)} />
    <Composition id="Short16x9" component={Episode} width={1920} height={1080} fps={30} durationInFrames={totalFrames(30)} defaultProps={{ captions: false, music: true }} />
    <Composition id="Shot" component={ShotStill} width={1080} height={1920} fps={30} durationInFrames={300} defaultProps={{ id: 1 }} />
    <Composition id="Short2" component={Episode2} width={1080} height={1920} fps={30} durationInFrames={totalFrames2(30)} defaultProps={{ captions: true, music: true }} />
    <Composition id="Shot2" component={ShotStill2} width={1080} height={1920} fps={30} durationInFrames={300} defaultProps={{ id: 1 }} />
    <Composition id="Short4" component={Episode4} width={1080} height={1920} fps={30} durationInFrames={totalFrames4(30)} defaultProps={{ captions: true, music: true }} />
    <Composition id="Shot4" component={ShotStill4} width={1080} height={1920} fps={30} durationInFrames={300} defaultProps={{ id: 1 }} />
    <Composition id="Short5" component={Episode5} width={1080} height={1920} fps={30} durationInFrames={totalFrames5(30)} defaultProps={{ captions: true, music: true }} />
    <Composition id="Shot5" component={ShotStill5} width={1080} height={1920} fps={30} durationInFrames={300} defaultProps={{ id: 1 }} />
    <Composition id="Lineup5" component={LineupStill} width={1080} height={1920} fps={30} durationInFrames={90} />
    <Composition id="LeadsCloseup5" component={LeadsCloseupStill} width={1080} height={1920} fps={30} durationInFrames={90} />
    <Composition id="Props5" component={PropSheetStill} width={1080} height={1920} fps={30} durationInFrames={90} />
  </>
);
