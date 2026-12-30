Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798647261;
	b=OJViBoHRye/wVjV9/yhD7wUFkWoTy+gJGAFjDMYlvx7ajlrLmKRHM8PZ/rWXpoxeXUIn
	 dCHPq3UYh45BPKLqIeso3XZ5Is0Xk1GgfZ68bicyNKTPm+8TSvyErq5xzqhU536wRhfok
	 0wMbteFHabv4munCBrJ1HsVrpw4rdVs1XzpMbQSimq0xoe0Mfr0dgqfc2DKqTh2rrSaMx
	 +QkmjIW3oTQHMWun3NQhA1S8g15bwa6M8wswuAbzFPsxFuBmzX0F6S3pDffPoWJCnIyUb
	 pXBHhNQ7K6Ahrc89E/N0GtebLvwo5JLQr2tF/j+vyJmWES5nBOqNZF8fThr2Rf52icQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647261;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:MIME-Version:References:In-Reply-To:Reply-To:From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=lJJWANLGu1TJ+qY3L9WPtw3QxvwmdVaTbbImGl9dx98=;
	b=RsZ5T2ayDGhz2wne44yq1ZEVk5AKCWMSK2OjK4GPwPNDf9i3oajvA1/teoL2gjjDk+QV
	 +LLdNlCMzbI+da9v8NNTf5i9fa824gAQWZziPIjUyuU0C1X0hl0L57/67710Rejsz4lZB
	 ZYU7LPYOGBnGIIH1ZyEnXAahFIcVd4nf34ft7kk0rcP7ogJ0OyTpYV/DXroOUqh591wdf
	 ko+DLNooLhefVNluH0Wfun0P/0cSeyMzUJGoDzSu5tFqnJLZ8Mgdv62OqMgbpGD/IP5dK
	 5MuJutFsY0jSrLTWYy/u+hi3Y3IhtPsM6pS0/c9LqYhhiPzJTVbIk2Hf3fqmP6ISX1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=danga.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C49606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 16:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29C49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=danga.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-68253fd60b0so2427416d50.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:14:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798647260; cv=none;
        d=google.com; s=arc-20260327;
        b=pXci+4i6e/fE0rSKTafeADmbIQTBCsAlKm5JI8lTK3sPWaAk02gwNQ0BaiUlh/rGzx
         O8IJgO07/J1hsk2E0ue5vWlNw62SOMYE9P/DNj3qUIqhb1TBgDszP5fpOpqYEQa6XCVP
         M02kbIMHhb1Kpii+S+fmJXwEoXNtU3dPMpZ6xLD9I2RiOkH1iGxvI14Ryukbi87Qt7DN
         3f7v19vJTBzPEq+1EdFcjROjPcKvWFQifTHiGWzxg7wM9j5+vqNj65PVCCx9vvKgGaFq
         mNEA9cAOamKiubQuoTvhnXgsM3xXIFeeQSRlMqb37iTj0h7Wo2yjmZ9jSQx9Oe9+ZaQU
         LqKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version;
        bh=lJJWANLGu1TJ+qY3L9WPtw3QxvwmdVaTbbImGl9dx98=;
        fh=y05zeYbHCOUsybR3TGXZ+zuMrdMBKnY8WDbeHnoeUXQ=;
        b=jS5TKUusvDZv8IdHvNhpDvLVAkkS+z6fcOOWDOnzC/2IQneCuIdPb4EnicA4EDObxg
         3H60026X69nnFstfflfwhkJkvLdJCQ4IEFF+BngI8kNeGiLoqtQKjl9XYjHkXWHt2ORq
         vqI67SqkMQTL4yCjPgM/Ws+M4LJzCSYnYJ8408wFfaDu3vZXpYIjs6BynAFlUhhqlz9m
         QhQrwCVtPuDgt+i0W6s52famNDMBa3a0ffTvdB3UrWtnX5lcVV7/4gyKtiwGG9tM6JF6
         +utK9zOghngrlFcQ5xZk/FB3utxXtRXCrm/qfiA7lcKgTjZccAwqwJjpLFZ9u1AZBd0o
         uN/w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647260; x=1799252060;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lJJWANLGu1TJ+qY3L9WPtw3QxvwmdVaTbbImGl9dx98=;
        b=TlAXwC+ZJjpVOr/ENNSkW3eubPmNFTa646nhKTgaXwTBfx0ilPIrPqaCacbSoV77GG
         QhgRt0tRr2sKLhQPjLdmq9ueEmeuDlyZBc4R5Akvt/6pUWBOgCM+ovpXOZp56YXswW9G
         EY0yhu8rVnLz/Gbh5eNb1U+Bow+pMnkoY6h5lCraCBZFRw9Ee8x6doHsRS4nlD/4ozCk
         f2Qn6cgxkebW0fjxomAskI0mwqBIwOnE07H06zD7QvyIQX9MN2xnCurk4d9YZ7Nm1Uie
         Hv4nZTMB3Jw0yxFECBsJIqYayCr4mMGF5mICCJq9PCNSaZdjueu5Zk74gxAE0uV6JPUy
         oYsQ==
X-Gm-Message-State: AB4q+uG9iBimrQDkQJubr3dKH1gSOglV5P8aOz8Dvm/Ty6ernxRABFJe
	v8Zchp8h7L2rPQ4HIU8YVg2R1ER7vFKy0VF2Si8PfUFtj5PES65gdJReDj3Hi1p7xa7w7KauDl9
	UFTkUbVDQ02I1w1GyiYP3BxxsY1m1L5Y=
X-Gm-Gg: AZFdTZdSJC7DvodTjhCO43VP42J0KzRlJoIAvCefitko3ehAc7IMRzVrsehv7Ne55Cu
	I3lWqGSF53YscItIm5asHfsPGj5ea3pOzMXxKSyh0kHdmUZJ2of8B/Ddz+XXl7syEiqOi9QNbcA
	LqDCWbCNOeQsi1lCUGVg9Xc1JnC52GD7fq6SX1WJyUNIsNlyc1Hx5JA3a+3tAO/JtCyBH33soij
	CCBtSoL4Iz7E6RDIeckJzyMuWqTI0JB9VGVkFYR2sFOJUqWA5MTCEW0VlknaqGgQ2tZyODUrjnV
	fFjXSEq/8hBmXpGUhZ+icMGPAn5SLGoZXNIsVRLTlTGswT/BuFUTy6F9b29WvLNYpzCQJiTLcFL
	vw28P0Em1l2nFc73uAAHvC8y5rsp5tDy/sNnr+i8/u+J9xSPQ2FGNSXExejEvVsSAlITHy1+FnQ
	P2SFHRK+KxVx4TUrTEAioTBQA6VVT7d2UQaYG0C5tv5qNv/A==
X-Received: by 2002:a05:690e:1c1d:b0:680:380a:1125 with SMTP id
 956f58d0204a3-6820eb7da14mr7846288d50.90.1798647259795; Wed, 30 Dec 2026
 08:14:19 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
 <20261229-bradfitz-vop2-endpoint-interface-id-v4-1-6810e8ddb453@danga.com> <20261230-new-sympathetic-frog-b5ddc3@quoll>
In-Reply-To: <20261230-new-sympathetic-frog-b5ddc3@quoll>
Reply-To: brad@danga.com
From: Brad Fitzpatrick <brad@danga.com>
Date: Wed, 30 Dec 2026 08:14:08 -0800
X-Gm-Features: Aa3M54oSWuZd6pcf8XI-92xzZP3BezXBtm6fvDr_gD6j-lsQ6fcNDqUg2i2lzEw
Message-ID: <CAKPOmqMcSewOktpYhf8qtBgBzbKSAdwoUzisaf6DBuDQW-h_qQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
	=?UTF-8?Q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Damon Ding <damon.ding@rock-chips.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 12:33=E2=80=AFAM Krzysztof Kozlowski <krzk@kernel.o=
rg> wrote:
>
> On Tue, Dec 29, 2026 at 05:46:47PM +0000, Brad Fitzpatrick wrote:
> > The reg of an endpoint under a VOP2 video port is the output interface
> > id (ROCKCHIP_VOP2_EP_* from include/dt-bindings/soc/rockchip,vop2.h),
> > not an endpoint index. rockchip_drm_encoder_set_crtc_endpoint_id()
> > parses it to decide which interface mux to program, and id 0 is not a
> > valid interface.
> >
> > The NanoPi R3S (RK3566) dts ships its HDMI port disabled with no
> > endpoints, so I wired it up myself and got the vp0 endpoint wrong:
> > reg =3D <0> instead of the interface id. It had passed dtbs_check, but =
at
> > runtime the interface mux was never programmed and instead I was left
> > debugging a mysterious port mux done timeouts and flip_done warnings
> > that look like a VOP2 timing bug.
> >
> > I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
> > a vop2.
>
> This does not belong to commit msg. It's obvious that you need to test
> the binding, no need to write it.

Dropped in v5.

> >
> > Signed-off-by: Brad Fitzpatrick <brad@danga.com>
> > ---
> >  .../devicetree/bindings/display/rockchip/rockchip-vop2.yaml | 13 +++++=
++++++++
> >  1 file changed, 13 insertions(+)
> >
> > diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchi=
p-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-v=
op2.yaml
> > index 93da1fb9adc47..21a2b1248232a 100644
> > --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.=
yaml
> > @@ -112,6 +112,19 @@ properties:
> >          $ref: /schemas/graph.yaml#/properties/port
> >          description: Output endpoint of VP0/1/2/3.
> >
> > +        patternProperties:
> > +          "^endpoint(@[0-9a-f]+)?$":
> > +            $ref: /schemas/graph.yaml#/properties/endpoint
> > +            description: |
> > +              Connection to one of the VOP2 output interfaces. The reg
> > +              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
> > +              defines from dt-bindings/soc/rockchip,vop2.h.
>
> Unfortunately this feels wrong. The endpoing address rather defines
> hardware port on this device side, not the remote.

Reworded in v5.
