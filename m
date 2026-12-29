Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798505340;
	b=kBVTuUn1BpR1c0PWD3+X76nrVFpooE6aJSn7aUPjo3epdCPyPwpYDPaVrfGo75AgqWtg
	 0UgXHLcNwW7/yKdwvC8tsDtDOn2i2Wo/xwshyGv1b1aVjJOLMxFEc0pfNE6ihhHnm8+N/
	 YjLIuRHlv687BVnVM2p8zJ+spEKOu3E37h0p4G370zg5wovODc/uD/hHZU1aKkmjPhV1f
	 8hRyNeAty6aZHBhB6R5IUW2XKctIK0hYw4/c+fL7RXAAx910uMGFIT9bpL4BXtyXmzaNm
	 wfotbRT4aHrbLl7uzXejywyddR6JqGPXM3m7gMiRPnZsqmuHMdVIBq2vChl8twTvvAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505340;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:MIME-Version:References:In-Reply-To:Reply-To:From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yx3Jtc56Cng5hrBblqpjyGQUnKYY4ksAQkCpvRhIY34=;
	b=rDZg1/4YOhz0IdyK/wP1/mpB6Bbtc29N0lQVoMUglDoXTf57e0I18LZyPo+OOAO532A0
	 DHjEA/Z4WrVUllDiTimzAC3vw0OXC8QLX3tAeoerDNCFJnCZLdHuHFW5OE6bB7OK/EKL4
	 sr/6ipwh4Q8fKP8rDq4o4Kw6Q3X+qo3fd2xUy0dxiLF/L9Zv/G3PiBsB1qE78Ud7f3EZL
	 lr5c7KiwH3gIb8UbHg+0p+kd3z1xbSsut6bYRTnrX04nAgwwbPIn+QZeCKLtLdpot/wDu
	 G+BrFyyJMHuhhZnvEnvSNApZGVSWPKKNvbNBe98ssa9ClylPyzmx5x1LzIjFeFGCRUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=danga.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=fail smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914AE606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 00:48:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914AE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=danga.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7d25a7276so43429727b3.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 16:48:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798505338; cv=none;
        d=google.com; s=arc-20260327;
        b=ODKvzBNcOg0Of3mrI6QfyWTGUIac4Ny1jF+GrdJde5n5XVKrlgMfpJURmSJfKqWt40
         WPmNpuUetzEZrVMc8T4f58jXbHwGCMxMXGUpO7NtaLgviRM27aWb0ACkUtDqnij35iUd
         SgYbps2zHPnHjvS7dlqWu1aVbRa0AcN63B+GUyFt6YW3mOfXeszH7VF23FLTrE2Pneuk
         zDA+ML8Nm8q+xOYWGgvjRuWtN0uKmCTvcXUsTsdVurjwQu1DVZBBHXcEAzO2+2aadexP
         B7YsnRO/PQ6CkphlXaJo7n4kTwmxcy8VJY2r3X277f2pxWnydjRR/rjpqnDHYsR/iHyo
         9QFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version;
        bh=Yx3Jtc56Cng5hrBblqpjyGQUnKYY4ksAQkCpvRhIY34=;
        fh=Je5kR1NTo06qX7nR1XixkCUPJHMVSJVWU42vj/FymPA=;
        b=CUwtmfQTus+GWmVRAx7JVz+dZg9b99l824he3U3tqgcqquovQ7kygeiU455FkqfUQc
         8LHicf/TBRJQhdO4G8HR+UKXwV0EoLk1jbELp+bftRXKyIw209NUqZ6x/qrxH+dB2kto
         BM2DUtLZFY+xzyqK8RUx1w6T+3SZ11Eog0H5uoLE9kglZVeHY/4TEO7D+UgcUN66lQs2
         BjGIlUmdZF7+dE5da2O7RQWNZn4C/y36aCQfo2D4vYGXFFBpuyep3dm/jbl4faFdfnBd
         dMuIXV8QGwF9kXZ/OAE2WkgrEIyLZC9bJP89vaHcN8WEPP4OZhRVKZqeHk7/IMJwvY6d
         89nQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798505338; x=1799110138;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yx3Jtc56Cng5hrBblqpjyGQUnKYY4ksAQkCpvRhIY34=;
        b=bkNXLzblzEM9wQjVgw2nj29P0LWrD+0j/jfc1lca8y2UHhPy+vuxdjRsIvM776U8eY
         RFczSiajA7C+/B7Z+0tJDV30MT9DLUoxfkhgjr35Lxb+JJgA0Onfmj0q5gilulF0MrBi
         4aVO1evdQOFTDL5WfyawZcgNRg/dmezNJooflk8bvdhhaF6B1ORqi0WLvjr29EHOE34I
         boaaTLAky0Fy2B7wZB3APtoOeJMzJUEMFlmTwXiioakJqFJsk2LEsh+4Aj0XeH4FbVCq
         tz+Cm66KHoC9OpDkVTmjrBOUpUBJK4ejNheHXa7thwKaAT+df1IaKgoLB8vNrzdXsE8G
         dLgQ==
X-Gm-Message-State: AB4q+uExgZ1YSG6BxXhkxWES5Az33n7H2W+/iIvi3YIEPG56XdUpYPeN
	cHvwa7zH+ml4Y40XHlSD9Uc4z3aKarPK6omFqEmuiOjZ2eCW90pn07FIwsg8/7cIh4ACip9PEm/
	bAjR/bSLBD/JOrAka6qXcDrWXAsUZIxI=
X-Gm-Gg: AZFdTZeEOCWzIuq35T9U3DPetKB/3dME4+C0DcNFThP9BTf4X8Ewq1jphiHrKVq+nja
	Qe9znIWzOFg3pXgGHBzyueV0TNw9Lb/zVIJgQb0RPota7sYoCd+emGTN2Kk0DG7Rdt+gWAF8KyW
	SmtAhlcu/cxWJRP5LmJ560KKS+McMD+g9HOzL2A51HEv3To0pKdbO7KW+9IpDAoXXtp4AmcJUZZ
	VDAF94f9lQq3jiON2I94wjpCfSf6TsFTn14tr9tRN/hJZKLxzi9WBzpriqgMF9n+SRYwlmeVBYd
	H61frrPdSTw0Aij3HO7/HM821UYI52i5rScGFxkhrep/9GgMyQ+XTKzhwfHt9HJDUeqMeH6IcP+
	HFkKeSF4bW3cgEj876McICUHJte1AbWSqsH8nAVMrNVsRL+Ce7t/CGZ7srjyv+WCtXmQWoGg4yf
	S1BwXTfxOQAoPzJOJh9A1+gn26/s2QC+RhlEJpSUXM5+rZXA==
X-Received: by 2002:a05:690e:408c:b0:682:2717:8e16 with SMTP id
 956f58d0204a3-6822717939fmr3787966d50.68.1798505337598; Mon, 28 Dec 2026
 16:48:57 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228-bradfitz-vop2-endpoint-interface-id-v3-0-71187a4b0368@danga.com>
 <20261228-bradfitz-vop2-endpoint-interface-id-v3-1-71187a4b0368@danga.com> <sashiko-outbox-290931@kernel.org>
In-Reply-To: <sashiko-outbox-290931@kernel.org>
Reply-To: brad@danga.com
From: Brad Fitzpatrick <brad@danga.com>
Date: Mon, 28 Dec 2026 16:48:46 -0800
X-Gm-Features: Aa3M54roh3W3pHGZujFK1glkJCYJgf4PY-KncoNDlvJxEZvTlFiC5Uygna2JQ5M
Message-ID: <CAKPOmqOFGmuLYM2J1dYAAAw6u2Q8=oe6iu5juvP14Gia-j+KyQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 2:34=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] dt-bindings: display: vop2: missing Signed-off-by trailer in
>   commit message
> - [Low] dt-bindings: display: vop2: endpoint reg lacks upper bound and
>   per-SoC IDs
> --
>
> commit 0ae5405589bc50b32e4233160717e794186d4341
> Author: Brad Fitzpatrick <brad@danga.com>
>
> > dt-bindings: display: vop2: require the output interface id in port end=
points
> >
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
> [Severity: High]
> This patch is missing a Signed-off-by trailer as required by
> Documentation/process/submitting-patches.rst.

Ugh, whoops. I had it earlier and lost it during a git fail. :(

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
> > +            properties:
> > +              reg:
> > +                minimum: 1
> > +            required:
> > +              - reg
>
> [Severity: Low]
> Should reg also have an upper bound and per-SoC constraints?

I tried that earlier on (with an enum of acceptable values) but then
looking at git history, it looks too fragile for its value, requiring
maintenance when new values get added, which has happened.
Checking nonzero seems to be the sweet spot value-wise.
