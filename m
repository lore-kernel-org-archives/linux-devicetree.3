Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798053608;
	b=NkL/etZaIredtO985P6x17swPweRPebcmn/MSsCOQhYY/km4H3Zolz3wVjXl/KokexJ3
	 bGl/7O1MyuqMUfpANgUhie7CYY27Q2igLy3aXNksGhf1E2CcOvdcn1Pj35DDKKiDLRUrv
	 5o+uJI5Rw5s8478uRNVIsKDTGuAOYAiUPV//spfOVJu4WSja47uTL77s98oQui3QZ5gqu
	 nZOMT7tt68We7S4clNSf06nvwgOnW/ZJSLQ53POFfY6mKM8+TDr2cLRhPuTldZyLIY0J9
	 TDqKz2MosM3c/Nzfyth2A/rwsHrIOTclF7Wjc5zsFNVgGaD5UNatqpZjjNZOSSAkQRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053608;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=HTSERdR/Sjzq6b+8vTdHG9WGZnlHYnczE2zfpt8QLgg=;
	b=AlRVTGtXOjS2R38JhtbCsGbqf+5NcMuDFAouUJNpFLIvFqzapZcvJGZA6qjJ+Imvfhs8
	 PUPUSKGoz5yRYzYPEobZzZmPjsVJnnG70ehKMLKFxKp5967Prw/ef651vO7IE42jmhBdj
	 0x0rE1yFjPoA8LfNvIxhmT9TE0noD7GYzW1YPqniHLBtZkQiiF5Bqk9GmigJ1nReAI3PC
	 lYh/B2NCPLtVpYKXgLezbvunT2N5XyzIo2MbR6HRM1JIFv4vNNhAA9DccoWmQZ0i1ZeGz
	 /MkxktJQ+JydKbm+bDbafLhF39xkq4eehjP/fFOaCzdJ1cmYhngCSPgKTnkC2/NoSiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=amlVfonk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F70F606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 19:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F70F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=amlVfonk
ARC-Seal: i=1; a=rsa-sha256; t=1798053563; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=c+6NZNMCxik5wuzk0mSuD+2RVKVPvHughbg4rksn97YHTnBzxIuuzi6ERhntqZDU1owe2RhW135a/DZE9//D3L9/jAha5LKeM3Yh80dH7U3aCzhCmCYnejDb97uA7a5waAQ16UOHLtorqQ8Sn3OGsCqrKuLLZBuEsA7vGW5jj88=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798053563; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=HTSERdR/Sjzq6b+8vTdHG9WGZnlHYnczE2zfpt8QLgg=; 
	b=PCAj0sUf4q9vYts/u5ZO1zuzgCH+Zv3tyUPmBnbdSqEynnM9AYqQ0RaiNfYy3ua8e5I1xcwXgFHf8XpnMTL8BJlKN9NsVoAOE8ZZhNtir6NSK6XPtCxd8olyzYewoeKtsm5udDWah4uCQYip/EN3BocpXs7O+qJhycTblCdyAeg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=amlVfonkIRqAxnd4DHU8hZo4Z02TdOkYCSUP//3tdgJatx1krHrk1vThnQxzTtfd5lHhoVKy1v3r8LhYHyWoHiKcXOSzFXsOmXpLS0q61eQ0J+DdR3bbRXplmDBF4zRq6vvXSuCNk2rVpO/YHWH7J+iND4OD6bZ8f2wk3PvcQM8=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=HTSERdR/Sjzq6b+8vTdHG9WGZnlHYnczE2zfpt8QLgg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798053562274884.146771248266;
	Wed, 23 Dec 2026 11:19:22 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Joachim Eastwood <joachim.eastwood@gmail.com>
Cc: Sandy Huang <hjc@rock-chips.com>,
 Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Dmitry Baryshkov <lumag@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
Subject:
 Re: [PATCH v2 1/4] drm/bridge: synopsys: dw-hdmi-qp: Propagate the bus format
 to the bridge input
Date: Wed, 23 Dec 2026 20:19:13 +0100
Message-ID: <Qt0DAMk-TSm8Erp95XdaDA@collabora.com>
In-Reply-To:
 <CAPSPb=sSLJLyg63U4X4W7Ar2HmF26-xmBeNfY9sCkj+g6DanWg@mail.gmail.com>
References:
 <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
 <t2Q4iuKtTVe_1xb2exldCg@collabora.com>
 <CAPSPb=sSLJLyg63U4X4W7Ar2HmF26-xmBeNfY9sCkj+g6DanWg@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

On Wednesday, 23 December 2026 19:53:24 Central European Standard Time Joachim Eastwood wrote:
> Hi Nicolas,
> 
> On Wed, 23 Dec 2026 at 18:07, Nicolas Frattaroli
> <nicolas.frattaroli@collabora.com> wrote:
> >
> > On Tuesday, 1 December 2026 17:34:41 Central European Standard Time Joachim Eastwood via B4 Relay wrote:
> > > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> > >
> > > Propagate the output format to the input, so the negotiated format is
> > > available no matter what follows the bridge.
> >
> > Why? Wouldn't the MEDIA_BUS_FMT_FIXED case already handle this case?
> 
> This is error I got without drm_atomic_helper_bridge_propagate_bus_fmt:
> 
> [drm:drm_atomic_helper_check_modeset] [CRTC:83:video_port0] needs all
> connectors, enable: y, active: y
> [drm:drm_atomic_add_affected_connectors] Adding all current connectors
> for [CRTC:83:video_port0] to 00000000bb6b4cd1
> [drm:drm_atomic_add_affected_planes] Adding all current planes for
> [CRTC:83:video_port0] to 00000000bb6b4cd1
> [drm:drm_atomic_add_encoder_bridges] Adding all bridges for
> [encoder:84:TMDS-84] to 00000000bb6b4cd1
> [drm:drm_atomic_get_private_obj_state] Added new private object
> 0000000065d096b1 state 00000000558f815d to 00000000bb6b4cd1
> [drm:drm_atomic_get_private_obj_state] Added new private object
> 00000000903ba0d9 state 00000000e0a09c87 to 00000000bb6b4cd1
> [drm:drm_atomic_bridge_chain_check] Found bridge chain ending with bus
> format 0x1018
> [drm:drm_atomic_helper_check_modeset] [ENCODER:84:TMDS-84] check failed
> [drm:drm_atomic_check_only] atomic driver check for 00000000bb6b4cd1 failed: -22

Yeah your patch seems suspicious. The bridge chain ends in RGB10, its bus
input format will be MEDIA_BUS_FMT_FIXED, so dw_hdmi_qp_rockchip_get_vop_format
will return output_bus_cfg.format which should be RGB10 which is then handled
in the switch case, so it's not that -EINVAL being triggered.

Unless someone actually finds an explanation and can justify why this would
be broken I'd rather not have this patch.

> [drm:drm_atomic_commit_default_clear] Clearing atomic state 00000000bb6b4cd1
> [drm:__drm_atomic_commit_free] Freeing atomic state 00000000bb6b4cd1
> 
> Note that the HDMI failure on the H96 has been resolved by fiddling the pinctrl
> settings. See [1].
> 
> So if you think these patches for dw-hdmi-qp is useless, please don't spend any
> time on. I know the drm maintainers are swamped with patches already.
> 
> [1] https://lists.infradead.org/pipermail/linux-rockchip/2026-December/082517.html
> 
> best regards,
> Joachim Eastwood
> 
> 
> 
> > > There is no functional
> > > change when dw-hdmi-qp is the last bridge, as the glue already uses the
> > > output format in that case.
> > >
> > > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > > ---
> > >  drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 1 +
> > >  1 file changed, 1 insertion(+)
> > >
> > > diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > > index 9842209288369..eed249aca1e23 100644
> > > --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > > +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> > > @@ -1026,6 +1026,7 @@ static void dw_hdmi_qp_bridge_hpd_disable(struct drm_bridge *bridge)
> > >
> > >  static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
> > >       .atomic_get_output_bus_fmts = drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
> > > +     .atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
> > >       .atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
> > >       .atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
> > >       .atomic_create_state = drm_atomic_helper_bridge_create_state,
> > >
> > >
> >
> >
> >
> >
> 




