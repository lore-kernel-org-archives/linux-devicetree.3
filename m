Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798495230;
	b=WP/cv61rsX5cvr//iW6AQm6Ni3UNuVNTqTiPfhDpnhecOrStjnY79GOcBgWgFkakV+W9
	 bxTeG0qTUlZtDHheHYN41NeQti0G+63nwdGHGvscto1f69hJMUxPuh1Me5qgZakvjoYI1
	 cOEjfOHFfyDA1LKwKt0L+X14nKfrc2ZNoFfri18tS5v2YHMsmd5EP1JxMssTDIVdUHB4R
	 3NJVSfOrFq0Y3baBhGI4xH4B8Hx7f11LYqhh4gNrWWwbRb2j3SJ0p3bUwY3Ds+4JoAfMj
	 m3W1PVHaSYjGsLMDgUc1hEmCIxDBmHC+4rBS6uaSZuQQZL2nq+vwCMMjtHsdiEdTtPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798495230;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:MIME-Version:References:In-Reply-To:Reply-To:From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=JWLUK5DoTN3f+VKb+RZHK5pl6xwGevq+buR1Ici3fX0=;
	b=E373Yg1P4PW/cpqjb5NcxSGoRKhgkhOUg5cEl0nkXgirQlSwjvD+PhOWVj4u2hZLpCGL
	 gdKVVgebpJE0sOAi7i37LuG3QrRzN2b/MTQUF42v79P/GuJmRzJEWW3Cy/hzUnx9dBVRA
	 ii750ZGH4utD29o/ji56r0Ja4ha73IyVeVkpomV1kgbF8Auqcu2Gi5UfBbPy8suY+uZ1M
	 FM39WirtMGCYCN837Jj7yn1sDurrBdFYE6xLrDciP5qLvT2jIVTp1qJ9lvsXB01CT2zs4
	 3V7Uc27WOu6cl1+kwOrJXYKFxQMr1T4izmOwfDFi5qt+gSCHM6anjJ7ICh+kAHKsvNg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=danga.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04B4606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 22:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=danga.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-68254272790so1587711d50.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:00:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798495229; cv=none;
        d=google.com; s=arc-20260327;
        b=C/OX2GfUX/zsT7x+Bu9EMWbBA9UJX7X3+0VmHCAV4fNBh37qDEvLnMfxypYceXIQIh
         21GOWVSn5xzSsWD8Cyupn3pjgjP1O8z9emx3oY+ro3n5S8M4AHY+piFFnNLlYkaOdu13
         Y3mwcEydx/KyHXBBFk0IpjlN4flppgE3TtV4PCB+Yics2K6ZQiGYKLgFLwKU/p5ppv9n
         Y5son7zVLkFmGtEgzG6FoUtVj6q9fMoc4nPUXOY3Inb+zmyGWyGmxwPI+CLxdm35pYyc
         fRKhfRv8kvqPsB3lVNcSlkAYxHUAPafSSh0Y/Li+/ptgOjGbe4ZG+wdcq5qOdXHzCCcc
         DKiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version;
        bh=JWLUK5DoTN3f+VKb+RZHK5pl6xwGevq+buR1Ici3fX0=;
        fh=D7k0NqZhdgFE/TgGQHcvE2TXxe4JW88rZYrvwEegR1Y=;
        b=qxZfkIt3/j4zAVxj+r+PBs+EkVNZbEoHRaCfnlLwgZeAD7ykAWBYvXIgfasCFilBDW
         ai3QqzRaW+0tjKXefHVeFTUNVENlHJktDD4QJ7oiLT4dcNGW3VP2B6FfLs+mY+lTApYM
         haGl/3XM3SlPTk6xkmVfZLkGpUYyDy1qQvRJzciOikikAbJvjKe60POAA7Qxn6Cl3lQC
         DO0ZPt3jOOuDFN4mIwcN5EQBV/YFkh7zxjn8hAnBEFe97HniVWy4S/OW1cupejoDPNw4
         IbvXEf+k1G8VRiPC3A+RIRs4pKeyAG96OAt3iQwAsAcaZ4KYKxW5IgU1C6UqKenHDocP
         MgKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798495229; x=1799100029;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JWLUK5DoTN3f+VKb+RZHK5pl6xwGevq+buR1Ici3fX0=;
        b=Y21oHvWpTV9vI+utkkUhEdyvGAYLio81jFIc5oWODbhBeL8oDgnzyyH2bk9EQ1jB+l
         vsh3YXz9+FFRA1BFN+CJyj23u2k5W33lyo6DdCEGEpa+tvE8zqjf/FZZNJFMqs/bGggM
         elYb13reIfam5JnadQSD1Vu0QnJayDDUgKSLKYX+i4cxJWEEYwWT1s9LgxpBIDnE4GK3
         o2/IU58V2GDr3z0e7tRiVcaq8VCZ08s/fMGVCdQQESX06nG5b9bS9yN8vYhFhs5n7zAn
         v2D1CbXXJ8IGtdrINbQV1ednMNpfaxd0W4mQz24aF/uibedTuzJmW2IZ/wXAnW4yhgF5
         XBuw==
X-Gm-Message-State: AB4q+uF4AGt2gfCF5RiSHcWJ0IkUxbY628w28SyFazGt3DXdkohW/oLh
	4jbHVnfA5ePhDBu0haEmQYja1vQ1+9AQTd0Ijl4Vog+YTp9CoLO4B7cEWMgLJuBl7/x8o6Nnkas
	Qzh8aYAhvbPEcQtumyTv6shfA+fkVN8M=
X-Gm-Gg: AZFdTZdcLlm8t0ojyG9TUPmCjRRMNyfwURRCtnSliSArEf1vgVnP290KeEqoQe+hfLH
	dugo6XUGJ52JuyrBC7Rh5g6KH3iVOpK0FHi0vLzSvsYKI0ctAubPDL+gbMFRPRmeM3lzktJwVu0
	jfdNg8g8EDyCYgDebw9lANYDMW0Beqe8P90m66EqGYzjvqLdxMJQdfW+Oz9NAX54aRrGa45NOL4
	a3wCBgEyXz/zU5v6KWKQx3CjyyWwQSudvCok2YNGBLZ1umgxgaiVirNkXIr1FTUoeahi/M2JJr1
	fEBFjXioeyHeTzKoZDwQrsHAP+ryEuJv4Oo/GWUxFLaW97o7xRjf5cKQHMy9U/6khxJFjEP6KlC
	ol72rScU6SDYUj3D1Z6a4qmvtwGYhDk+wKDw90GM0rOq465NW5+IbBuo7w5Bgkbs6HVVtTXQWa0
	m8hRB6CoDGX/CBTSUGXHDUt2uUn4hC3lmBuRs7rzqwKd4njNHN8Yb2px6xPzZNdjEsklY=
X-Received: by 2002:a05:690e:128b:b0:682:1040:ea69 with SMTP id
 956f58d0204a3-6821040f627mr4874632d50.139.1798495228573; Mon, 28 Dec 2026
 14:00:28 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-bradfitz-vop2-endpoint-interface-id-v2-0-5b0e8bfa7c11@danga.com>
 <20261227-bradfitz-vop2-endpoint-interface-id-v2-1-5b0e8bfa7c11@danga.com> <14db8565-390a-4f6b-8841-db5e9e991a54@rock-chips.com>
In-Reply-To: <14db8565-390a-4f6b-8841-db5e9e991a54@rock-chips.com>
Reply-To: brad@danga.com
From: Brad Fitzpatrick <brad@danga.com>
Date: Mon, 28 Dec 2026 14:00:15 -0800
X-Gm-Features: Aa3M54pieVlu4RcTgm85otEe9cpue1I0jfdJYnsgwBeYzoqMl9WtOdUfzZs1Z0k
Message-ID: <CAKPOmqNFA12TXr_KGP4eG5y8WoMbtRFwgM5NRJctxbT_EAQOew@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Cc: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 5:19=E2=80=AFPM Chaoyi Chen <chaoyi.chen@rock-chips=
.com> wrote:
>
> Hi Brad,
>
> On 12/28/2026 12:14 AM, Brad Fitzpatrick via B4 Relay wrote:
> > From: Brad Fitzpatrick <brad@danga.com>
> >
> > The reg of an endpoint under a VOP2 video port is the output interface
> > id (ROCKCHIP_VOP2_EP_* from include/dt-bindings/soc/rockchip,vop2.h),
> > not an endpoint index. rockchip_drm_encoder_set_crtc_endpoint_id()
> > parses it to decide which interface mux to program, and id 0 is not a
> > valid interface.
> >
> > The NanoPi R3S (RK3566) dts ships its HDMI port disabled with no
> > endpoints, so I wired it up myself and got the vp0 endpoint wrong:
> > reg =3D <0> instead of the interface id. It passes dtbs_check, but at
> > runtime the interface mux is never programmed and the real cause hides
> > behind "Invalid interface id 0 on vp0" followed by port mux done
> > timeouts and flip_done warnings that look like a VOP2 timing bug.
> >
> > I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
> > a vop2.
> >
> > Signed-off-by: Brad Fitzpatrick <brad@danga.com>
> > ---
> >  .../bindings/display/rockchip/rockchip-vop2.yaml       | 18 ++++++++++=
++++++++
> >  1 file changed, 18 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchi=
p-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-v=
op2.yaml
> > index 93da1fb9adc47..4805b4a49e7f7 100644
> > --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > @@ -112,6 +112,24 @@ properties:
> >          $ref: /schemas/graph.yaml#/properties/port
> >          description: Output endpoint of VP0/1/2/3.
> >
> > +        patternProperties:
> > +          "^endpoint(@[0-9a-f]+)?$":
> > +            $ref: /schemas/graph.yaml#/properties/endpoint
> > +            description: |
> > +              Connection to one of the VOP2 output interfaces. The reg
> > +              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
> > +              defines from dt-bindings/soc/rockchip,vop2.h, and not an
>
> > +              endpoint index: the rockchip DRM code parses it to decid=
e
> > +              which interface mux to program. Interface id 0 is not
> > +              valid, and a missing reg parses as 0, so both leave the
> > +              interface never enabled behind a misleading port mux
> > +              timeout.
>
> Please drop these comment.
>
> You don't need to explain what happens if an incorrect value is entered.

Will do.
