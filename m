Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670428;
	b=CZnXXBC+av9PsTAydqRp6PJxjqJoVzkiVZh8eSfxxnISiG1invSi32AqMyAMGdCBJfQf
	 Y3jZJm94l3991uVjNk+tautwdSW6EN/WTD4xlx5yolkvTwt3uKsAXmmV9gBH/fa7wGNn3
	 TLDxUGiqncmULepEYkoSaPEHeRlIf4AcuHo8XYZ9HLoafAEOqJmvppP6N0B5NG20guYNR
	 9bB30pzYd2zxOglkNU6gYeuHCFyUus4eu0NwSuAMnW2pJ7NnNBGw79LJnyQiAoTwz+si+
	 Qc2Js18fwaFTAuUD+5IU6P9C87rhy7lstaKZWtW96668SWsabcaKZlnVh5jo/WBnOhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
	b=Y2MxHjAdQ8+Gf2yRFF4sH7ZgDmfRGglbMK+3D1Suhs3yLWrs5A+2uWUXzxolDalALl4p
	 5MzCzP3e4ss7HniSnT4aqBhlYOwVr3MJ15Tyz6gjUnuZOw6MNQX2bHtcTB6mST2y/NBMO
	 EfWBUGVSNjchpEHFJbOfFFxrH8oklR2sL7g8X8vRGpXt0RFc40G7yoRieaODqwYoFz0Nq
	 bXaLBx8LJV7N9q8j+azV99472TQ2xXJRi6tw4H4Yk9QD2lAL67v8g0kP5kr55kDe78tWU
	 SR0KluGqCfSyztfPNxHDLJlqg1dv6NCc9ULzLYucsFfrooMjTKriBJ8rclWfNWrUwLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfOp4T0H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A862C606A338
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 19:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A862C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfOp4T0H
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8149838eec.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 11:07:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796670427; cv=none;
        d=google.com; s=arc-20260327;
        b=YESYbz55IFY0zm7HLSSMKrNXl6Kj6+2c03zj36pZd7ralUWxm6ovjTa/rYqe8ilnp2
         ITkqse7Tb7Emha3M2RZaeJVHYMD4lQjdfSzCirUutQk/OcAoB9mcNcRlrVUTxtSRbMv7
         7nYKgjWAXYc/1Gwm/V0l85SQxENA2VMJEsiD3v2zc0olsP1oZFibX2PA+bqvVqG9c0VE
         UVGLUdVnwmPq7ehf9sqmYkfXJZD/4ssL4pFUhQM2bXMoe+lTOAQSLH9sdLsWiRRG2GDP
         TA7TO83LRsE/33D+WiQH46yno1uERlVDfQ9KCz0gvjbK5ZPi6ZDoWnTOsw2tLPMJ5iht
         ikqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
        fh=rbkzIElX6Ewf3os5HTVZAhiI0ngHJS62gUGlMsz6XSg=;
        b=Mpuur6OjU6dMiKyWttZUZo4TnQRg272fbWhSnJVYl0CwRUji6mDnMSDDGgjlX2LQ0R
         UgXbSRRNfk3Lwf9eEPVihHNs4Vv6aT+kEs5sumfBkOK5KMUchpEEV3rfEJ7qvdTJNK26
         n8NiMnnWnhI9a4idCN/PNiawlbAQRPZvIqIA5EokDMuxNRdbP0cNRpj7w+EACPXzaY1F
         1kOfvXxe771arfPVHId4hASxK6cW+5Fxk0TFyIDkJ7DRWj5COGe5egcdtqMw/PQi8i1D
         gH/LsXL1q21OLZt12/dAyVlr/NJ/V4/vom+K1NN/yaSFPRrH/pmLyuXXGvGfK2MQNdYC
         nyGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796670427; x=1797275227; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
        b=ZfOp4T0Hgi3/t8eJhShlWzwh9asvK5UzbvzIXMzdwgmI0SaH+1aiW/zbs700BLG0d7
         0YBm6YbDKO/5a3jjMeHJ11BBJbHk/rsxYgULPMTyfSgqnbbzTuVtWUyCyLB3o4m5hJd2
         gbPQhVXtjj7mGEZc1Gz5thXqBs4T9aiZZnWi8xjUDdix686NSYGUtVMkmEJBcJQxDFHh
         G+6LaMGUaqbbpnLZk74g+9Cv95PkX5CtJ9xw/UvEMC1It8i2YySQ5+wAeWpgZgfqr6wh
         xcc9uWE4vE92WSrESclHcFOlXGhgUCDaz17+HmMUQz2bcay0eHXNbnE4hLhM1LWLBZLz
         xbYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670427; x=1797275227;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gkfS4M588mtQDXygRFhVrFtboRX2R5lStVCPWrV+fc8=;
        b=VNZ03MmQELoi5Z8xHgUsEvbWAFeg9NElJLo03BdQdX19QMUntPvDmIpxBzCp7AOkXN
         bif0ZLrwQJ88/WjLgXBkXWDpp1AENij4mG6hCJqy8TKWzY0Cmvj9jBR/Qs/yv8u9+/8v
         glg7ZrKHjNsNl+yIzsjV/mrUbwHpdwDpdYVQJAs9N9akdR9hR8Vzzvlnhwj3dvqBfi66
         DqO261lU6ZkugRD+NQS0eqwbSy8mFBGA6m9V5RwGEh99Ivw5pKhceb2Cl6N2Dy6+0s6K
         BzT8IzB+6ESs3g+mQImApdBNg7+knB927Y/R5hRmVk87g3AShljhbOGhwZVCvv1frUmL
         XSvA==
X-Forwarded-Encrypted: i=1; AL+hErFFdNSH/uUjoLsufyPhx5Au0G+p1mrPbV0wQ/A62c3j+CJEra1aQtxi0PuyGKCC43gXVNUBmUqZj5bQ@vger.kernel.org
X-Gm-Message-State: APuU4Z8nQAy/PHo5vkAIR4cUvH81QHB6QbBtjPXdeUHjwkVaf5FAtBt8
	ozqmk3N9R+PWD9suhFYBXJBDTffWZakZBllsfOH3a5MribVrYhXnojaPVRqpWqchJEXjsH8kK6+
	RKUQcZDaaop4ZKnEdvHkvX+hfYkTihrM=
X-Gm-Gg: AZFdTZeoIOuMIx12xyTOop/VFSTdGoHa3SU5E6eOQqPQrINBi1/ZO+/adYFCvOWiUiN
	spVmocABPi80EErzJe9xlGZPECSqNBnt2riG4sh1OJo8sQZ/Yoc/3avc8d1ZSUS9WDeAeq6RRmH
	Sd6HFRrjH1JEfaK4NdEhh3cH6GHMJdJtM8OHzSgyAAn2kgOFEEgnVgz5L9FhA1Cmgi8StFfgMsZ
	8Zk/1as8r6TolMt1CrUH/Ft51JIS+jQI4/SFpNQw7XuIWIkK4xFhAbEJpVj6wFFBoFUPc/duDP+
	Ec8nMJq7M9Q5gC3NZFCoJaNEMl45tVfQIFgAavNiTJmhTXIlL5bRFCx449o0amba5YnpQxQY0tz
	MYNLC5/H6Q8lvMfoSOVepuODHiSTXDzRx+iuwgusQpanPEyHI0TpbNfVOGjHiHf03RYmVNGpn2S
	excrnQ3WcSQc+vILDAbbP5URfAgVAM8g==
X-Received: by 2002:a05:7300:c011:20b0:386:c4f1:bbdb with SMTP id
 5a478bee46e88-38752130003mr14328413eec.21.1796670426535; Mon, 07 Dec 2026
 11:07:06 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125112613.237333-1-clamor95@gmail.com> <20261125112613.237333-5-clamor95@gmail.com>
 <20261207153749.GA474919-robh@kernel.org>
In-Reply-To: <20261207153749.GA474919-robh@kernel.org>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Mon, 7 Dec 2026 21:06:55 +0200
X-Gm-Features: Aa3M54oERPlvWfBhXkyd4C2PARFnazsA8y3zt0px9z4tsoYCHR5eM3zHizuzPg8
Message-ID: <CAPVz0n3JoBfP-F47TGpXZZBZ6S+sigCdEiNBiM2ybo3iPtkd2A@mail.gmail.com>
Subject: Re: [PATCH v2 4/7] dt-bindings: display: tegra: Document Tegra114 CSI
To: Rob Herring <robh@kernel.org>
Cc: Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Sowjanya Komatineni <skomatineni@nvidia.com>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Mikko Perttunen <mperttunen@nvidia.com>, Hans Verkuil <hverkuil+cisco@kernel.org>, 
	linux-media@vger.kernel.org, linux-tegra@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D0=BD, 7 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 17:37=
 Rob Herring <robh@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> On Wed, Nov 25, 2026 at 01:26:10PM +0200, Svyatoslav Ryhel wrote:
> > Add a separate compatible string for the Tegra114 CSI, as it has a
> > different programming model, uses three additional clocks, and does not
> > contain MIPI calibration logic.
> >
> > Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> > ---
> >  .../display/tegra/nvidia,tegra20-csi.yaml     | 37 ++++++++++++++++---
> >  1 file changed, 32 insertions(+), 5 deletions(-)
> >
> > diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,teg=
ra20-csi.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegr=
a20-csi.yaml
> > index a1aea9590769f..6296f3ab1d0ce 100644
> > --- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-cs=
i.yaml
> > +++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-cs=
i.yaml
> > @@ -14,6 +14,7 @@ properties:
> >      enum:
> >        - nvidia,tegra20-csi
> >        - nvidia,tegra30-csi
> > +      - nvidia,tegra114-csi
> >
> >    reg:
> >      maxItems: 1
> > @@ -24,12 +25,12 @@ properties:
> >        - description: module clock
> >        - description: PAD A clock
> >        - description: PAD B clock
> > +      - description: A/B lanes clock
> > +      - description: C/D lanes clock
> > +      - description: E lane clock
> >
> >    clock-names:
> > -    items:
> > -      - const: csi
> > -      - const: csia-pad
> > -      - const: csib-pad
> > +    minItems: 3
> >
> >    avdd-dsi-csi-supply:
> >      description: DSI/CSI power supply. Must supply 1.2 V.
> > @@ -121,9 +122,35 @@ allOf:
> >        properties:
> >          clocks:
> >            minItems: 3
> > +          maxItems: 3
> >
> >          clock-names:
> > -          minItems: 3
> > +          items:
> > +            - const: csi
> > +            - const: csia-pad
> > +            - const: csib-pad
> > +
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            enum:
> > +              - nvidia,tegra114-csi
> > +    then:
> > +      properties:
> > +        "#nvidia,mipi-calibrate-cells": false
> > +
> > +        clocks:
> > +          minItems: 6
> > +
> > +        clock-names:
> > +          items:
> > +            - const: csi
> > +            - const: csia-pad
> > +            - const: csib-pad
> > +            - const: cilab
> > +            - const: cilcd
> > +            - const: cile
>
> Keep the names defined in the top-level and just limit the number of
> entries in the if/then schemas.
>

I know about this preference and I have tried every possible combo of
limiting items in the condition section, none worked. It seems like
items list has priority over limiting with min/maxItems in condition
section. Maybe you can suggest how to resolve this?

> Rob
