Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612564;
	b=lMrZa8y8zGM9rsZGanXxiIjFtN9/ZfCmFvZr5i6/oTWs62ba3Xt5n4fIS2f1d5YdyzpA
	 DmbXeTOCK1S0AhX2fkjCW9MZNAfJjsC5hhkojJNOkek4W+hjRfyPYAWWqKhOfzF5by+Gn
	 8CP5sawb2/UDf5TO0kDuGCa/vQoW7cPrAtoRRfmDFUYKtA44deKILvo9EdtujO8u0DQjR
	 PIm4sYCfvoZgV4mzlgFlB82L5IBn7ba4vWc2itV0SLqlqrmhvzXLZbqKKj3EvODpZjj9j
	 VJz5ewZ2/cBVONM62gpW+DbwFoqQqbaUfZPqQClgfQvRg0rQafjvBdYv5pgkemUQGEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1hFIK32nMhFRKSrqtymQdnHN+xITjw0NN09rKL6WDqk=;
	b=Ap8Y08FXuDRkNCE3mfa91rnKX2ZiVaI8j7ITUDcwuItXi0bdYIsYWo1eaz2jyIea9LHF
	 DUrJz1RQLNwoTR9KqtD3i1YFrwsuzEdb8OFPZpnmdzTuQ9Dxe5513gSr5GaA0Hzac7gg6
	 BMvLTue36pVA8RGK3d+6XdjiGFKWNEEtqteWh+0M5tTk+2oCBIx2gsi03P5JCJzWFzVqA
	 nx1J6lPE3aUzSbo4p6NDWXVdrQAfSzD+RVuis2MjGkp0+U/N36TX7KLELRmZt39SOhWBI
	 Wz4vZEGNXzEYIHoxQkIsqGWt7dASDOG+6+FM8hrJEa+q8pGgBK5KO8kta56wXvnD6GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="yZP/0Gy+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC90606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFC90606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZP/0Gy+
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2909757c88.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:49:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612563; cv=none;
        d=google.com; s=arc-20260327;
        b=SrB5c7TKZaeNoIiKDBpy6Qwscpihob+0rzRnpm+CRjsRUMehGmRh3SAouI0KoH1jEU
         atVWHm1UeLUty5lnc6S96PBuoEWAKfyOzfSRP/pmaPw3y7/2n2uVUjdEuPkviLAPDNgO
         8Km+Kk7eQpdHTwaJRM4JU/nJSp7dl3YWn06Kw/ihXs9Y4eEJnbivR+jYv1aN8w2cB3q2
         BMH3k2kxLRVVJeu/xbkLn1E4EIXcKnuU5pGITYyO7EX7lYIX0UrN9btwtSOWN5vMRRWw
         z2pxJY/9hQTT1htUm/ys5J/+oLHBsLgsJxiwVukrti5ldXjJ1tzZYH/rh/t66cBir/bK
         C6kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1hFIK32nMhFRKSrqtymQdnHN+xITjw0NN09rKL6WDqk=;
        fh=GOB8TDw+dlid7BTm0wavUpebalby/tD6JZ7mOU9KqiU=;
        b=fWer4VgK5FJMHXbSMlg8F8C39MMO8Uh5eJe3vgY4g9wNaj0csYa1FGhLNJBAoX3O52
         vKmS6ozQQRRHppqox2lkt7i8BeEbwXM1KwXiGSitBC30PXcK3lHI3F2dzQ641G2z1Inw
         MmDcZFk8ck8WEIl2KsFWuY100FmYkBqZ4derEtbv1C4HeOYsioEzArY2RNC2iUwn/6pE
         vQqa59BuDUPMLQr+Epj0448/b+dplppnZ4QQwI/qS7l/7qkL9gMNYjh2l30Xc7ikl37t
         upfkE3miVcAC1DWxDBtFeWffHUcvRnfWnLbu1y5ICwvisxAp7HPGZkiBTZk2WIDp+G0q
         KjSg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612563; x=1798217363; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1hFIK32nMhFRKSrqtymQdnHN+xITjw0NN09rKL6WDqk=;
        b=yZP/0Gy+ScMBFEB76BEnEG67wOybCxtmbPLSFPDexWTdmpjOHsx660RupMXeSTYeUM
         lrGSLyHgTnlsKDc3AMk4RPn5yMM3vrvb9jmF22RmVA1eK4dPUB1HwV0o59OWad0/KQ2X
         wIhnG6gwdewBGkx+wfMgiFdkBLx8/MKNPK7dSYGfdwuXrnlVu4ZXOv8rUG4/wA+mO7Oj
         KpNEi+inHEu0eXXsl1Eh5rd3hMq6YWxebOChmBaw7/fP+LcY8KujmfmWJZE6gWEje0Kr
         UIDdMkMwmQZ4OQeTSvxEFlicYL/cFZ47xD65siAHd6ljIREKuZAvSapX7Zq/uT7keaH6
         O+PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612563; x=1798217363;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1hFIK32nMhFRKSrqtymQdnHN+xITjw0NN09rKL6WDqk=;
        b=m7RfEK7F0pB8QrEueWBbzgkP8bEo0OFtu+2lFseq45YG0C6QBgn3Xp+TK70559zZaJ
         BCN9U80jgjsxMBTozFNvjQMNreqSfOQWAMfD4uZJOTw8uyfEe7i5jYJ+1bYb4Fkegdl9
         k+xyasz5//chE7r/6WwWkuZIi+X3A2o8KvHRXXnd1zOrRfXjvvEHJlYxhmGCLEKlaCgm
         SNwHYzhcHATkTDgQXHG150RuvzSfVYNgiRro1UfyDiintLPgmbAi3c5HkHc5LLEmdVNt
         bUYWpitGpkYESyJU9OdOkWyZgFcxfEFlvIc71STjBjgMjUd0xfJGpQRlJjZegad91gZ0
         6ipQ==
X-Forwarded-Encrypted: i=1; AL+hErEeKxll4GCr8VknGLJiiWyHWLw2DRtN5tpNp9bv6i1zWHc6gyP0GrHWeSxNwJG+U3sr9XfWrvjNbd6b@vger.kernel.org
X-Gm-Message-State: AB4q+uEIQ3VKa0G++hWBR/Jd2+t0h7Vxisqqp0DjqgZJoCSoSINGzHho
	EoDuS+RGMMGR6jyPV6Gq/nFwcRezprW46LKVO6CUqcfm+RC+4lGB5aGOxAHeY4Zjy0yyRZjga7J
	yMtYpEDOSzzCj9A0MaEXutmgFnPMXPSg=
X-Gm-Gg: AZFdTZcMuKMHPPB2nG+CbM6uZqjYuFUQHaujyR/Rf6WbpVgeI1mK67T+Dv0SYRHVOhn
	bBZ71acFUPr4vcX62qNxSslNLIm1bBJ/78CKSYbkmSbc+WhN/fqqdKbXtloSncfnrbUts2Vz5G9
	uSOfauO4efoclavLMMXeSlwjEXTKwLC9HCMcgEd5DeqGmTphvzC/1w7d8MQxNgZapqy5iZMjolW
	ZO3ZCTnStxum/RRtGZF9orTUAKQovEd2uY7g5IpDwVNTk6Z8I9ACGf6BjB8skTJUIdiXcwEHseH
	EZcRWI7+23Vgxsa8fFnLpUG3W4tuWxllKq1dSECAuHnxKjIaIoThXgNK0ADyCzgho+4fLTGucEz
	8OmW6aUjIPz68XVCZUxo/b2ML/bsuqB8n/m5PomQsTth0oTLNG58Ak3RsYwjTxl+yXh/HR8Qznl
	lFsF3zKEgqkARXF4Ncrc14cjpJGHHDcsSIqPYkr0ldtNDWbUOzArig+qnndv58GK7oRXnVJidg
X-Received: by 2002:a05:7300:6d21:b0:386:b089:3520 with SMTP id
 5a478bee46e88-38a725f1a5cmr7411584eec.19.1797612562850; Fri, 18 Dec 2026
 08:49:22 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-tegra-rt5640-amps-v1-0-8c1d66b818e2@gmail.com> <20261218-tegra-rt5640-amps-v1-1-8c1d66b818e2@gmail.com>
In-Reply-To: <20261218-tegra-rt5640-amps-v1-1-8c1d66b818e2@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Fri, 18 Dec 2026 18:49:11 +0200
X-Gm-Features: Aa3M54oKTAZHAEkFaCo_s7VumYgExW4oJoRfrCYJglfpNrHFCTZKI_j2MXey4dc
Message-ID: <CAPVz0n1yQgkZPx_XCMqYVaOPgaAHYjqH94vqdeh8V5q9KQziAA@mail.gmail.com>
Subject: Re: [PATCH 1/3] ASoC: dt-bindings: nvidia,tegra-audio-complex: Allow
 several codecs
To: azkali.limited@gmail.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
	Thierry Reding <thierry.reding@gmail.com>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D0=BF=D1=82, 18 =D0=B3=D1=80=D1=83=D0=B4. 2026=E2=80=AF=D1=80. =D0=BE 18:3=
6 Alexandre Hamamdjian via B4 Relay
<devnull+azkali.limited.gmail.com@kernel.org> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Alexandre Hamamdjian <azkali.limited@gmail.com>
>
> Some boards put speaker amplifiers on the same I2S lines as the codec.
> Let nvidia,audio-codec list them after the codec. The first entry stays
> the codec the card clocks and configures, so existing device trees keep
> their meaning.
>
> nvidia,aux-devs does not fit: such amplifiers get their stream and their
> sample rate through the DAI link.
>

Hello Alexandre,

If nvidia,aux-devs does not fit, then you should configure it as audio grap=
h.

> This binding text was drafted with the Claude AI assistant and reviewed
> by me.
>
> Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
> ---
>  .../devicetree/bindings/sound/nvidia,tegra-audio-complex.yaml | 11 +++++=
++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-c=
omplex.yaml b/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-co=
mplex.yaml
> index d5506ff4a4c6..3f558c99a93d 100644
> --- a/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-complex.=
yaml
> +++ b/Documentation/devicetree/bindings/sound/nvidia,tegra-audio-complex.=
yaml
> @@ -86,8 +86,15 @@ properties:
>      description: The phandle of the Tegra I2S controller
>
>    nvidia,audio-codec:
> -    $ref: /schemas/types.yaml#/definitions/phandle
> -    description: The phandle of audio codec
> +    $ref: /schemas/types.yaml#/definitions/phandle-array
> +    minItems: 1
> +    maxItems: 3
> +    items:
> +      maxItems: 1
> +    description:
> +      The phandle of the audio codec, optionally followed by the phandle=
s
> +      of further codecs sharing its DAI link, such as speaker amplifiers=
.
> +      The first entry is the codec the card clocks and configures.
>
>    nvidia,aux-devs:
>      $ref: /schemas/types.yaml#/definitions/phandle-array
>
> --
> 2.56.1
>
>
