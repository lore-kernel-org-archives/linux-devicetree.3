Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796827844;
	b=Lt4YE5V3XjJuael1ygxxlOy1wloFCWrKTBWMhCYfMLWpqMptR3D+lyc4K7i/TQPvigA4
	 owvpIgNVcmPga2SY27Es8M8Q1hlHZCq0OIvSQyqvnQDd9dc/RG4yEBYmwavrDvINNEXF7
	 SxrZAaTuxSXr0tUIPt5DZoTssHJ74bynUJ2OHSqJub8b/pX3OjZEMVqZ4EgqyZwBlASSt
	 Xi5KOdFcD3UjYOtwUyqsCqgQ7EGLxv9Qf0jaOUl6fdQMGtVrNKWnnOuqJ6Y3H6zlEM647
	 VS6Ms8lhNvJ0BEISQaKDt8Cxldnuvl60tFGxqiSYHWXCxrGBRnyYnFpN/C8bPf5wuXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LRPY/24vyKCTgq/5ectGYNBjYtZbfqOKtnd4X6Bnb+o=;
	b=1Ek5bNukp45lJQK553bUbG2r4eaF0+qijukNBRD9sIyTgq7/wPDKXMQx531Gdzb+xrzS
	 lRSLoxXxq7iZ4cbomQZNQUgXkUzupydYKWouaiIofYBvRgV3znZrqCyYt8dZAyiH30Ua6
	 4iAMN8YonwtHOKJ9CUgt27tKu557FFi4ZaFwmFZ50BxOWpYhj0Ef+V6Vdb2Or4/sxuqBm
	 8kMc/B4+TBRFsFOqhx2LGwkpAYSY81wi3yergv52BMVCuuRufenfSyaRDJaMJlmLQ4pJR
	 Wi7BZYsFQuCtky18JO04MtJ1aRbjOgdanNnQWUd9Vx8cFwLHyOfCA6gVvjjmKq69VsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eE1nt6ff;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133C8606A687
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 14:50:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 133C8606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eE1nt6ff
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-949b0d32315so86948985a.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 06:50:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796827843; cv=none;
        d=google.com; s=arc-20260327;
        b=N5IX+h7g5YLtA4q2kgMgpILOBQkY9VnflHI52taGIl1ZhR007XUYF6+DJxYZLBILi7
         UwNhuiCbo1B3dinVhxCz0i0vBdMPByCToEVEG5yHmPYP71oOgVsLXfkU2LRCP1PnUHyZ
         W+fUioiymkz/5q3FBrHnVwzydgt0zxmWrgMhtxDgQglhQ7VkYsX1JlnXgMgivS8v3OcW
         TX+nX6LcOTiX1M8LCIND0uiXCR+s2p/gQltdD10SB44lAhmiWOqRDmxeuAK+3uMZK9zk
         nOQcke1KW5Xd6daCporQ056nxplOzTi0AD/x3K87/1fcBedxt+bph+0bUskygIshprLQ
         P4WA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LRPY/24vyKCTgq/5ectGYNBjYtZbfqOKtnd4X6Bnb+o=;
        fh=4HBsbeo+bpm1dmuZV3WpB8Z7gEKJOQLzqGr+ZQTVtKE=;
        b=MXgNQ35Mk4HjQY+k+vAiDkJ0Vn7I5OGlPOgMVsHRm1ADfdd6qX9GrgJL0mnG9czbIZ
         PGTkqQNObgL7RZc9FqDiKbnIKAeWkoKPVyCERsTeXbVNw/2O/SR4jHLyxwB5/Suz7DQv
         Ar/5U2kO10QLgutBcZ+QQoqi8zidkNIyd3evXfzXS/DXHYb2W3dBCN1s5R1wBQ7dKaMz
         qvBsVYJtRG4chLOkm+CKnTj55WO9K6DKfO54toyLf/FWmLuX0smy6bsByJR97AawQ8cc
         A30sZ6VgzVcOafLVIdQ5Umt4HvcKsCMTUDvC8pZy5b2cwPqyZUyyOnTl6hiVDExFPZmJ
         dMdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827843; x=1797432643; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LRPY/24vyKCTgq/5ectGYNBjYtZbfqOKtnd4X6Bnb+o=;
        b=eE1nt6ffGS2J9yOPIBmCX08anyBmEz9+osyV+y94X4VyaBVMlCnHL7QalbLInDC5ne
         Jxqr9hAcUBwaqByE8MavN9svTS/zS46ABkz97fhlhI2g8y6K8sWXKD7I9FV+AQ3PO3nd
         nACd04q3jXxVKWFyougklMi65VcbsGdp1vgU63bzupCFFBW8vA2Z0K9Njfx1Doa1YU3J
         kLOf0vYRbSWMTF+aVeUY9ZPjTPhUyw8qHh5yJwvpEPhwmXIxQW8mE0pYIpK0v4yz5hE8
         JFFtHB77yjp6HfgqfurAxk5ZdHCFrnVzeQkxfUSdrcGMfs0/iiH738GnV5erYTIP5Hv2
         MNZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827843; x=1797432643;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LRPY/24vyKCTgq/5ectGYNBjYtZbfqOKtnd4X6Bnb+o=;
        b=m5i6G43QieHqfPMSNyWAAJdo2txAug9Anb39cDNqhxuNIl7guYxu49t52cip/JC1xP
         Vc4uqnSFOP23EYdOxEeq4k9xLTqQ1cAivExxsppJyPkct8hobWvT8Yl29KLgAMEZjGIF
         KRSYiI0MeJFmu4g/T2Kw9jRBeDdMZIywK91khha/MQ+Qp+mF8D7KbmBAZwqFflKBw23Q
         6poCuzaE3EbvstfcgZjlO1NX1ITdWL1g0CnaPsXHNIx7OedVeUNRIbpgoogDQ321br6y
         hD8bQRxOz7V9tEt53ZPFsneuxHgonoBZmxxDaIhQsGBNz1DmNWBGdfPHvMSS9uuuFhUz
         b5QQ==
X-Forwarded-Encrypted: i=1; AL+hErFBlX1EW/nCAIWyTptPmw1+GewIYv3U8TYvXScSGg9Ac9c90ytr9CUMZkZ8eDvKV2tF3+HrF+joUd/h@vger.kernel.org
X-Gm-Message-State: APuU4Z+H/svfV5EFu/ZQYlXRKXJzm4nZLSgLf6ydNcrwP3Olxlx1NezO
	myjvRlrX9puIOKSC9R1RytUY9EFTFVcPX/wonXoh15m8ufaY/mnvERPmNE6Erx8/af/ZokefvHy
	NsBVQaSIBZpEJt6H31FQcTW7nPcSdX08=
X-Gm-Gg: AZFdTZfe+nLuauJqPr5EEGLMCUtNzpZ+EezjNFAbBdQXz3BHBQFsnUMWO9uRTbMAaZM
	dcELrDitT+O57nJXg2RU3JsGKPwR9Pgo6mJJjp1i+VxJ7icwdMonIRg/jrVZ2PtqVNZQdzgx8sv
	dwJ8TYeqdyykqIvUgqvhfBCQVim8g4D9uHW7W5dRVARjuBi4OXzIZhFJCXfGyJSdkF3LqYOjnyI
	oQqzv9X9vg/d1i6dpOdfJZNH138XI+n0dVqOl1XIVnNmx8mQml4iSKmJMYq6ltYvDkeZON+26fS
	zL7PPB66t23ZRJ0yn+www9qEz9r9FHV1LRYj0ief5NUk82p7CL9GWmU3KwRErdKX4XE/4HJedzw
	BZqytIUwgYys5zsYY92hBRlkNiEUqhN1wB/D5BgSH8Z3vQRA8kqL1ioUfHcRbhpwb/sLfRA==
X-Received: by 2002:a05:620a:4153:b0:93f:1936:b229 with SMTP id
 af79cd13be357-94ac2eb6aa3mr513412185a.77.1796827842959; Wed, 09 Dec 2026
 06:50:42 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-dw-hdmi-qp-bridge_attach-v3-0-088dda295def@gmail.com>
 <20261207-dw-hdmi-qp-bridge_attach-v3-1-088dda295def@gmail.com> <pog4hyl6QQitKUftOCKfUw@sntech.de>
In-Reply-To: <pog4hyl6QQitKUftOCKfUw@sntech.de>
From: Alexey Charkov <alchark@gmail.com>
Date: Wed, 9 Dec 2026 18:50:31 +0400
X-Gm-Features: Aa3M54oVXTs8xxolDKVFHZC2z53PUO7qrFEWJpNq7GJOoIEtcp5LuNsuTVWQtyc
Message-ID: <CABjd4YzgB20ZVu_XcYd=sYgx37nYCUb_68ucZFmd0AvnfL69Bg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] arm64: dts: rockchip: fix hdmi ddc on rk3588-h96-max-v58
To: =?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Viktor Oreshkin <imselfish@stek29.rocks>, joachim.eastwood@gmail.com, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 6:36=E2=80=AFPM Heiko St=C3=BCbner <heiko@sntech.de>=
 wrote:
>
> Am Montag, 7. Dezember 2026, 22:57:15 Mitteleurop=C3=A4ische Normalzeit s=
chrieb Joachim Eastwood via B4 Relay:
> > From: Joachim Eastwood <joachim.eastwood@gmail.com>
> >
> > Fix HDMI EDID reading by enabling pull-ups on DDC SCL and SDA pins. Wit=
h
> > pull-ups enabled reading EDID works fine on two tested TVs. Exactly why
> > this is necessary for this board is not known. But there must be some
> > kinda design flaw.
> >
> > Fixes: b53864811b35 ("arm64: dts: rockchip: Add H96 Max V58 TV Box base=
d on RK3588 SoC")
> > Suggested-by: Viktor Oreshkin <imselfish@stek29.rocks>
> > Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> > ---
> >  arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> >
> > diff --git a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts b/arch=
/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > index e869f7ecf93ce..8833d04480da5 100644
> > --- a/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > +++ b/arch/arm64/boot/dts/rockchip/rk3588-h96-max-v58.dts
> > @@ -348,6 +348,14 @@ hdmi {
> >               hdmi0_tx_on_h: hdmi0-tx-on-h {
> >                       rockchip,pins =3D <4 RK_PB1 RK_FUNC_GPIO &pcfg_pu=
ll_none>;
> >               };
> > +
> > +             hdmim0_tx0_scl: hdmim0-tx0-scl {
> > +                     rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_l=
evel_5>;
> > +             };
> > +
> > +             hdmim0_tx0_sda: hdmim0-tx0-sda {
> > +                     rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_l=
evel_1>;
> > +             };
>
> hmm, not sure if that won't cause problems down the road. With this chang=
e,
> the board has two definitions here and in rk3588-base-pinctrl.dtsi .
>
> And if for whatever reason the node-name in the pinctrl.dtsi changes, all
> hell breaks looks ;-) .
>
> So I'd think the pinctrl override should do it via
>
> &hdmim0_tx0_scl {
>         rockchip,pins =3D <4 RK_PB7 5 &pcfg_pull_up_drv_level_5>;
> };
>
> &hdmim0_tx0_sda {
>         rockchip,pins =3D <4 RK_PC0 5 &pcfg_pull_up_drv_level_1>;
> };
>
> to prevent any such conflicts.

I'm also wondering if the drive strength overrides are warranted. Too
strong drive on an I2C bus once caused extra ringing and spurious
edges for me on a different RK board, which is pretty hard to catch
without a scope, specs and lots of patience.

Best regards,
Alexey
