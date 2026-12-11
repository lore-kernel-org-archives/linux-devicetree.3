Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796979547;
	b=yhDVPwWWNgDLh3OSu5+UAOX9L3hzTCD1MZMA2GYkVn0dDZ9GuX2MY3OazQDb9mQ+cgZu
	 Y+JdNpYK5Ae4ygk3Z1ptsA9J1i+766A419fkeUwtU9bN6eb6jFTi6df0plumlRjILP+tw
	 Zx4tPNfGIij4IZbAmXbrz0QM68Jrdb5M8cWTwQy3lvLqKec0U0CVeCroEVAM6GgCQvQgL
	 5DXJkiZinwFQYbA8EKxOyTtHZnLdI6Pq1ejXW64/3Q0tejlx7znQs0Fkc0hTadbxlRqPm
	 3svMk9NSVp/M6nvd2KX888Jsu6DNxTpd+R5wpu+xZGtBj4zNQuNYPKL4Pr/geYc5DUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=;
	b=izc0+Na3FB2fiJHrLs2WIUnxLYnxpHRhiA7FWtxt2m1vSRMj9bJDBzy3AJ86d/hDxPls
	 eXB3twtpO4U55W0xSfujc6xS/Z+exjI0rIQEpc7YiaZaOYnrUGTQNTibq9QYZbNwYo/Sc
	 Jaa11/CSG/xVF6sZNGF3yt14I7BYX8ElMHMKFHlb1X3iFUdOXDFxthDQdm/0JieenudoE
	 /L1gP3DOqJMIgoEhJkSzu2AbTKD2KLslbCbJPQLI65fnzVwClz5V2pHtfp81OzJSaf1uN
	 vZKXWdfdfuySzrJDy1v4A+7lquflE0zxpnjayauWoTJnJqcjGwh6QBsjaN2H9t7ctrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thingy.jp;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=mUSZrUtT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300F8606A680
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:59:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 300F8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thingy.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=thingy.jp header.i=@thingy.jp header.a=rsa-sha256 header.s=google header.b=mUSZrUtT
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so606864c88.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 00:59:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796979544; cv=none;
        d=google.com; s=arc-20260327;
        b=UVWEs567G4B/GzT7+K8zekcTby+LZEWixsbL4oBtKWiXvmHFUzrXpfvvOuv3NBLsr7
         icbDpNxuMmEcBa+seVAigHJwIMaGEIUPmon3tPe18ijQLNGOxA/5RgMh6xez5ZNYd0TE
         IhHSR0POldJME44adDyNftuxOLFWjRBjAMKY120ei6dUJ07J+cfoRu2O3JFXbz1Kzrj+
         kSWPmDYTKg51++lGhzCwaQ3zsmh2UGJtNvcIHEKze4y4iVSZ4SuubKVMJADjOVj00FWv
         8HTVs0VlV6fjfzkOXksWYXVoKq5Xpuf8Ujq5/ceK6TGzTQH40b2e2+pfmorZVXPh7Q0L
         E6TQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=;
        fh=Cb8X5zrA5Jyy/iy00eTXkOJrnCLudhQ0Klf8pJFZlao=;
        b=K1S0AtzT+uz1gIorYyTcxzYT48RcB2b3TvRrkD3mxV4Kh6tWL5Ml16Ngljb4lJm4Qc
         d/A9ow4obJpwrr2AjYN9bFHgM1SVCHJpxUtHivmaUh7EufoS5RT5XVBGcgESTfMZgvHo
         V5WnbZSWIVy+MjAQV+JSxqbPbluO/tEkMxjxJBOg1YlM5V2IywERMOes5z6bb60StWDm
         VJkQjUUFdXtXs2Wow380sAHd4rfAWEksOPgfdV6NqPSRlmnBRWJEvwG+U7KWoqCTAPvk
         D6kQkAu76aFxs40WnR3lu6QsAjq2kiuMG2WW2lqYhHhWbPv00ZziAwaA0oorlVCvOzUN
         8S/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thingy.jp; s=google; t=1796979544; x=1797584344; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=;
        b=mUSZrUtTB21jNVuuTzZSB0TGunMYFSRLWUxAu/3cejBEm1jfxsaEQ7cL/3e4wKCyUJ
         31i5Mvu2t6Y4DLotb6peFAZFpBH78u8smYsNL/kEFUBTkRFgdtHlQ77CS4tFValV52zw
         7KjOIHl/VqMcpRzRgbeefxNH3Eb99o5+3neIo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979544; x=1797584344;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QwFsTABIhhnL6GXw/RoitMAsRyvarENfyojwosOXxgM=;
        b=Mp7AwXLfPTnyGgmIc6hBIKgxgSKn9Q+eEiiq1ASbrqPbEhvM97HqvT4zzYQMHa6a51
         OhkRkDePeodEeA2Sp5gUyolsHzM38L/Vaosy54e4BDs8soF2KpstsC4ZTzYrw3sNQAED
         GJobCUOSL8N+VbMcliWXu3FWNEX+iuelk1sMMr/3+uaJnILEMfhIQj23kaB/fUo77rpo
         /D4fMPieJn5+RQNzA3+8uDOOvdD33F2GXOZ7eN5PjQtpNVRv/lHFj5oNdsxiU7eZ92sp
         Z8yTIqkr4G/HCUcE6MlFOYtHu3TzeFl7DlfQmbhqCfraMreg7ZJpn5IS5bshkJn8pXNj
         PY/w==
X-Forwarded-Encrypted: i=1; AL+hErFdeXGt8S/UCvFt6RdiGqwgMxdfPst/dYGF+bBEIVmTj6QNwiahoo5nz/cW/xEd7B7hWLu2+v+a1Fsk@vger.kernel.org
X-Gm-Message-State: APuU4Z/e3cZb5alAys8TIpbcYl2A7BZSPf56u7nDWkEHllNuR5lW9PEb
	lmsKo0J1qFJI4HZoT4WD4CwMZvzXZ5FzFgK4HTGyDN5aF76cdUCT0MsuwHskf6+zqVx76/53uDL
	2CZDCU/geNEj9vewhC9hLa11HyvGClcFoBfFJXMnfEg==
X-Gm-Gg: AZFdTZdabipmG73IxzG+wO6c7wHeFlsKthg8CHXIyiAYMkdNcDosB1DHoIdgLIlLyHe
	90tVy++/Irye9j+sqZO1d6s6L7YBiBFz+F8c3CHwm0Bm2pq29KBiCDOTzsUfs3Iv/uzY6MWo8tl
	M129IAyoPBkjvBiyTSXGtoJmwv8N54Sjqxyeg9mAg/dJjCBVlngWnNJ23+EapLBDHkmvt5veEbN
	HjYJOX4sjlEYaQBCpYbk/i0OStw/wwWFwpPRWTb0giCiDhGpEzhsqg8CT6CbmK1fOQrEw44BQga
	JwiYplVGuf2upmpWaK3ygvIEtIIL6Oah3fi38/HqYPQB2wT4J+rZB9V4DgIBk7O+yX7ez7hh8ZR
	+F2mrnyEZvxqnYfvJI5FePQwwfKYg1g1pYABcfflqz+vV73TuErW141bR+hX8
X-Received: by 2002:a05:701b:450c:10b0:1b5:ece8:4a48 with SMTP id
 a92af1059eb24-1b614e1c806mr1719913c88.15.1796979544097; Fri, 11 Dec 2026
 00:59:04 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210082710.7-1-emfox@debian.org> <20261210082710.7-2-emfox@debian.org>
 <20261210-aviation-catcall-6e911dcccdd3@spud>
In-Reply-To: <20261210-aviation-catcall-6e911dcccdd3@spud>
From: Daniel Palmer <daniel@thingy.jp>
Date: Fri, 11 Dec 2026 17:58:52 +0900
X-Gm-Features: Aa3M54pkwMQRYKYleiko65RKsDUZ5cQDhoPGUMwUdOijuF1ZiLEmDUshMqVKVmw
Message-ID: <CAFr9PXnXe0JD1O2gu3TUWSZD630ue2dKNKk7c6Ts=S-34w_uVg@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: clock: add the MStar M7642 eMMC PLL
To: Emfox Zhou <emfox@debian.org>
Cc: Conor Dooley <conor@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Romain Perier <romain.perier@gmail.com>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-clk@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Emfox,

On Fri, 11 Dec 2026 at 03:54, Conor Dooley <conor@kernel.org> wrote:
> > +
> > +    emmc-pll@1f247e00 {
> > +        compatible = "mstar,m7642-emmc-pll";
> > +        reg = <0x1f247e00 0x100>, <0x1f201790 0x4>;
>
> This looks wrong, probably the "gate" register region should actually be
> a reference to some other syscon.

If this follows its predecessors: There is probably a power on bit
somewhere (pm domain?), then a gate between the main clock/main pll,
then maybe a mux to select which output of the main pll, then the
clock itself. The clock tree on these devices is pretty hideous and
wasn't helped by some of it being in the devicetree (so I could
decompile a devicetree and work it out) and drivers manually poking
registers for the remaining bits.

Maybe looking at the devicetrees for similar devices in my WIP tree
(https://github.com/fifteenhex/linux/tree/intern-miyoo-master/arch/arm/boot/dts/sigmastar)
will help?

Cheers,

Daniel
