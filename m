Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228403;
	b=dCvvvIptDMrXlLbhp3ZWBP2pwoGD4PTiZs2JaXVZX0bUdek/WZjnY48UNf2iu8dUUxHG
	 RnUPtKvDM9P+o8+jKWS0H1ghEFKaUwZasgYZUU+pNwGROks2IEvScuUQY0PTemoS2Rtjt
	 EKsF3BFHCepxZZu65ZV2LXShoQXRxj1Tv6KCpqcY/GJ3pu5iYTtqwykT7P5LNIesJVxhy
	 OfDhxRK9ZS2CKY69A0EeKUS9f8r/2EmcIP6rGIFyMFIO7EJnCUrKaDrtkiQYxqUmXnufl
	 dRMx6BLbrDKReviXepkceZvhVIYUch2R+uqm3ss5IrNeM72zJo0ZRlcfYSaWaqQjjMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228403;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=RYBW/0qT5gsSVT57rPturEhLPcin6bg7fir1hBPW7Uw=;
	b=rXC9g3VDfdbXi1wPZ1lfi6qVtfs5NGHmhFqPhil6RflH7ntO95AB9GeGyo2p0JIBy2Ib
	 ATEZZNyyrVacLyFNRgMoBAHERM8Nhy6fJFtJpIBMmSJVj9ruwQAyhZwToFdMkzW3R68Hk
	 EZAFmgRqBuV02YZMApcbSr5EG1HvGRfWMEa2T6Gj++IrTGaCChDjD+1EldrLLsE9GQSho
	 mldASh+bX6Vwczu4yEcDc/xZIPZio/ScUYCjQJU/cWLGHXjlftYPtPqwA/qdCTfYX1dS3
	 jY6kJWu9ARo2nDHdJ2NGtPAurWq0T85Ok2kABv0novMao3uHULhEF0DnoT0S15iLD2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56CBF606A32C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 16:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56CBF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5ee3e658c72so7185182e0c.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:20:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228402; x=1796833202;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RYBW/0qT5gsSVT57rPturEhLPcin6bg7fir1hBPW7Uw=;
        b=Q2xXAwfkSnuIxjZhAFIMZrGgigM8iJ8WMsKlHx9i4dRXa3synKVU3m3btDEe4q690K
         a3B2Ts/dOOy78fI9RM+CbFKhZLWO4recPOk2C4w4HI2+giqfepLKxQRa360pW5kW0OcD
         ZmiSf1Ew0eXyCQEH0JORlH22wJqJVID8/dIskTQM2cJ6Jnsq09zLEruN6JcF5XjHjYID
         b2IA1VNzjUiWeDLp44UmoTiIsoTGBd/fMDwtlXHGPlTtOyp3o1VQdjbvM1rXlAobpYjN
         4uQOzkHhL+r5KFRT7TUqTx2JRKZrLuKc3ZCLZ8vbLCQpj2w01wk5Q+KwJ+9pLJ7W0rg6
         5aUA==
X-Forwarded-Encrypted: i=1; AL+hErFWt0pRUGs0c9BFEGUAhVXK9DbHWkiDYg8Rwkm80kwYOoFlCG8l37JpQBtH8nYgbgCveHz6QvrSUJh/@vger.kernel.org
X-Gm-Message-State: APuU4Z9sxArwPC/kBIKNgsjzfOz9oq/0MW67BZD44XIitTpE23NmtnR5
	rWzcKovYBn9xOqY6xdaBOxKeAd1iYSQOdHcr5BNzL9O58d/dyx47D7QcEK7SXFbe
X-Gm-Gg: AZFdTZcDxDYngGDCEKnwJmezfAlt2546HWBFiTsHDYeJvpdbdHO+80mACMufwnoP+tu
	KW80ZxMDYroBy0Zvf/of+fHiu4X10ERpGJZ6S4926CSVZDR2GlRnR1MRiFXZZD5kLj+quQ7qFcq
	+W30F7KJDRdWMAAmUJZlRiKOOetN73rb/u7AWOR3wxlCJeZCJTC2//5moGfpAWxaBh9rNYT+LR0
	/4sLfLe4ke4RyZx7hlA/8wCQ5KhdNNcOF6qe2BW10Mu4Sa8xvNlVGbYQ470maoP++qIMV6b0XHR
	b3aJgY5azuTMRC1uYHAOYEvU8sJln7d7vgGDWn2tuzZkGeGX3GV79jYUaf45FAZ4dfJi9YrIp1L
	8Ov8iTJILG7B+tFJ8MohQxk2i4u6BCnYDSQucbCKJWfAT5d94CUfMTL7fSQ+rb7GEV+mxjOdpfu
	3xtmVOn/QE1iUmB0DO32+hpsCAC7OcPyQNoJD9oZ41nSjw6UbFOa2iYOjFljr9jgT4d6v7Jj7ct
	5Pm+pSwx5p8jCCrj5ZbZhNf4Rq9udAGPmXi9Xi+Nx6Y2ABcM9CdNevhpFNpJSVCV1M42OG57cka
	GhrrsC47L68QgP7iV345r+Lmp+Xdyc4xmw1usss1V9kAO/l1uTipeacHW/i+B5eW6mOE8C10NLq
	OpyQFOGHV4iMIYck=
X-Received: by 2002:a05:6122:3b88:b0:5ea:e197:93d9 with SMTP id 71dfb90a1353d-5ee8af6eee8mr27658365e0c.19.1796228402175;
        Wed, 02 Dec 2026 08:20:02 -0800 (PST)
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com. [209.85.221.170])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b556db7sm39413934e0c.4.2026.12.02.08.20.01
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:20:01 -0800 (PST)
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5ee3a3d281fso8287669e0c.3
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 08:20:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEDgLoVmPb4WGcxSij4H2ruLTAEHLozoElElVl4HAjf9Auz8NxNV/dMbn1YsI7wp3AFF4EebjwXyOw7@vger.kernel.org
X-Received: by 2002:a05:6122:3c52:b0:5ea:e179:326a with SMTP id
 71dfb90a1353d-5ee8af0e017mr27488647e0c.12.1796228401302; Wed, 02 Dec 2026
 08:20:01 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260929124829.237997-1-prabhakar.mahadev-lad.rj@bp.renesas.com> <20260929124829.237997-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
In-Reply-To: <20260929124829.237997-2-prabhakar.mahadev-lad.rj@bp.renesas.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Wed, 2 Dec 2026 17:19:49 +0100
X-Gmail-Original-Message-ID: <CAMuHMdVGrokudqa=xrKH=c8gS-yQ6ZT+M1pL9MpyEtD4Fh4EOg@mail.gmail.com>
X-Gm-Features: Aa3M54rDJs6uQxMtPscoTdnUDSq8OwonMS6-D4pLEVGrzgyEurR7s5I7gSZKZ4c
Message-ID: <CAMuHMdVGrokudqa=xrKH=c8gS-yQ6ZT+M1pL9MpyEtD4Fh4EOg@mail.gmail.com>
Subject: Re: [PATCH 1/4] arm64: dts: renesas: r9a09g057: Add ADC node
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>, linux-renesas-soc@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Prabhakar <prabhakar.csengg+renesas@gmail.com>, Biju Das <biju.das.jz@bp.renesas.com>, 
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>, 
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Content-Type: text/plain; charset="UTF-8"

On Tue, 29 Sept 2026 at 14:48, Prabhakar <prabhakar.csengg@gmail.com> wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Add the ADC device node to the RZ/V2H(P) SoC DTSI.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
