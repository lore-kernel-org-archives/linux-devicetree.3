Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796629598;
	b=KX10So9bVVhtgMjzzOFEiQ5ZaZG7yHC7B1ZcaqzKV39hpBBBWK0ZF6Vp/kAkJfZSp1bL
	 hAsUTwz6V5V3zBY9xrVqLBMqlhSKtxVyKuemDvb9asR5ItdaR7/OYYozq5Y8Lw2xW14E/
	 6AGRl1LhL/5aRjg/i2YczpdU4ye1MZHh8UwryFvMD1IA/7O1afLLwX5wqrip/J1sia/bT
	 LXCMvdOp+D+Vq8FCzSop34YE1JvjmS4TN0vLJli5ic5OweUEkiPUV8VhPvxupxyt/AHcg
	 nWdAVF6eaGdgEyoWih7MyuaNhH74vfcdGPhjWbTSVY8cI4Gl2b2jASKm+25/tAXRNtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629598;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type:Content-Transfer-Encoding;
	bh=bdt39JxbORJc4a6ryG4th3ZJLu9vfwe0W5D9uxyRJdI=;
	b=iSvDwjnyaQyOG4brj1/vg2w2pCA9mvkbFY+9BBSq1EeUS5TYOKEPVPpBgk4o/2R+1XMU
	 fgEvGYXz+jeG3FnGeFEzD2stRLxGWZbeU8R+2275UKzrZeIU/n1eAmbvXaM5rzal92t1U
	 yojT1a2+fijZu+EyKPPO+ij0cFXVbLWPJDMYhDY2DuFERmxjoUcDxOsQhtyIBz3bI++yw
	 CKqNjjKDx7RihoUv8Ke7ISyCyhyrjqOYew4WeDfMZrdMO5wa+AfHn2od515ZgG95ppqxm
	 LusI7dTrWU8ol86L+S7I6kTuFxmGu28IwKgDejlmQPNJOsIjROH9P+qxXqoBFoI7WXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA4u79F1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.174
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E961606A332
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 07:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E961606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fA4u79F1
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b008db1662so25220641fa.1
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 23:46:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796629597; cv=none;
        d=google.com; s=arc-20260327;
        b=Y0Z+x3etE9uDJRA8xChrYINe7IrH3Iio+L09h/4M8Tsg5eIkj+4QvoKkVz2ZJzFkWE
         tO3k3NNqOJvya7oMZeT0UMxuWKiYxRiqulnuUUNG97sK30yx9gI+EYOhmy44QmBsA3dr
         2Ju37wP4h8fFfj7gFI3jk+QmjQZblyoqxrPzrDd/kXR3NAJLkWf1viHPP0zymDqA6THY
         c4XxA9JAIA9+iH25epMa4zfLImHVd8v4NhEX5vNBnTM+idr880YdOumY32ev8fgQ/E6l
         oCwKL93ApxpOpHTfZ2jkgDANfooAyT5G74cMsdbekLU7wwJ7/2iD8d5JxeZQIp2MCjcT
         1bvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:references:in-reply-to:dkim-signature;
        bh=bdt39JxbORJc4a6ryG4th3ZJLu9vfwe0W5D9uxyRJdI=;
        fh=Gx4RuTTFY2YWObfjeX6/OO7CUj+a/gCPGAVv9U6awdM=;
        b=rwAyut/GnpgMX4RG2fQjvhWJVj7M9fs4iedRVlRWSNUcMHj49ryUmyf6+ZG2JqaLlC
         pBhF2ZbfhaUcaKBJMI0iqGDrQzh6zzR22xN2Zw+/sbr8QuOU+c4dGQoAC9sgVItUFXk5
         7rVMiUfneIF3n8IRR51uJVz4Owgqh9q68b9OAAvhoEJnUNW+LnIrHuFqFI67+ZHQuewv
         EBcb/LuPk8I2VXtKFx8xYWHJRqOIFqAGn9ODXNiGckMFHVYgUVWaC1RrfTWmSpsrITYF
         WWr0GwUf6F0DyWyknRoIJFzdq7XkgwVGEXibZ7wZvxtZZfCwo+up4qVcqKRC+IFzpkyC
         A8Cw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796629597; x=1797234397; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bdt39JxbORJc4a6ryG4th3ZJLu9vfwe0W5D9uxyRJdI=;
        b=fA4u79F1ezOxJ3rKvmTkTlDKq7UWFRwdFHHukBFIHtCmVXcv7kSRyFq81T2YoBAraF
         8TXUwK/gct3RrGA7sTjRw7sFFFLMcqvralFnBUCcHtZRMETE9oPPCdJZENYhTsG1qb2j
         3kVOOM84Y7HoYxhFwuJZCjVvFbGKejS10hpUGaWxfFHYctnhuSR5vi1nBpV1zz1v3Ajk
         eeealgnJM3MbNqSepi+U1ikeCDEu/GVUk9xFSIWOKGLh7qgv2VI17T1dc2Jz46nnkvCj
         XSc5XlxFwxYTbAFuwiLlD8/wHnSUVZx2vDoOsIf5RsdwVHQWYpVO3tMHFBZzuhVlgs+I
         Rawg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629597; x=1797234397;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:references:in-reply-to:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bdt39JxbORJc4a6ryG4th3ZJLu9vfwe0W5D9uxyRJdI=;
        b=ViPLMhjVIyGtu3B7+VX0EnXIzoMONWFBBi+SlmtccWeXmQalFp2TLwwbdNlsMTK/AT
         LxgQLR3fj028ze59MLYNOJxiAqvbIQvQ0CdrM/GSLNg7X1UD/QXXoS7YyRRUDaJ3r/IV
         +22PQcRtxTND5wsRIFtUp4zZKOb/swY+g6VxgVKgd8EgHE7bzvo2J6iLxvHgg/yy2a+/
         AXEz/8oOCv16bqF7XS5ZWmQHzCSSWGBD5+RhyuPISuYNTEbhnCbE5slrTUPl50NbUebb
         SD/wYva6ASjzv2I9zrvA4abYsD9sO920/PY5y99zhYxAGvHXo7hcqvah7VmpcC6iW/5t
         i/aQ==
X-Forwarded-Encrypted: i=1; AL+hErEhA8HfLDdgLHBXpqBuh59TYBYdiY4/klAEATXd+Jk+Y0jXtvSOiceUmShxkNm0HHIpaBq6GJajivlZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEaxZh5k7Sn0L7M7M+2S7P/e4fL2tTT0mAA4F9K9gF2SzDzEcbA
	dGv8GTw0xWg0Ymq9zH9ALgV5Is4CvFaX0tDkh+U9bPK/klbbw/jJNHkCGWynYft6lcqZOq8FmeN
	/RVa7AaAEiWuul5I9DZyzKawgiRcLFmU=
X-Gm-Gg: AZFdTZejxMQ0Pf62oZrUdOruxZcQE/+09yZRlsUgC3SBq2D3QOfUdejSFxK5th5rdGS
	BH1uNLRM+jHm2gOBcK6FBkdhCFh71TfqvIrU2TvPD7e9jBfr+Pi/swZ342gmBT1uVsr+9PEMY8P
	UAgs/2q/HRALQvLrtRJnsUZS8VhcgO7fESedHbO6a+wlT3fEQceoA4GDCLh8foCYXD9+uFz5r5K
	bbLLj/fDxtAUqkFH8NQgMfJFkJaCDAzLJIuGu5znbW7Q/uboHJGgixEaqvY+p6w9tJ/xAmmUALA
	PuVtKIcLRoZeqo6aceVkbDkwk/zA55MO0R1V3N4HMNX/GhGfDw/LH2i0VfqTdNiGt1zcbE2B2NG
	YxeJWQfW/rIervKaWj6tpFRLo0OCgY4aRzCeOvRAkzfkZBqXIliFvmAYCvWHd/VbSeSkMRV3w5J
	3Ds90TYTEGuwVAdL3w
X-Received: by 2002:a05:651c:514:b0:3a3:61ec:43c7 with SMTP id
 38308e7fff4ca-3aff0ee68bamr29162941fa.24.1796629596508; Sun, 06 Dec 2026
 23:46:36 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 6 Dec 2026 23:46:34 -0800
In-Reply-To: <179661713395.531324.11436943405336457859.b4-reply@b4>
References: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
 <20261206-ov7251-strobe-ncont-v4-3-f4562c3cf5b5@gmail.com> <179661713395.531324.11436943405336457859.b4-reply@b4>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Robert IJtsma <robertijtsma@gmail.com>
Date: Sun, 6 Dec 2026 23:46:34 -0800
X-Gm-Features: Aa3M54owa88us7lbCLb6PNYKKxG83XfD2PYh_LTmbZueXpvloRAq0pLYGb-YYII
Message-ID: <CAPcTEm8yHf2Rv-98TO_xcgkzQ-FFz3B_GZeP_DUqzfCz-fDLcg@mail.gmail.com>
Subject: Re: [PATCH v4 3/4] media: dt-bindings: ovti,ov7251: allow clock-noncontinuous
To: Krzysztof Kozlowski <krzk@kernel.org>, Robert Ijtsma <robertijtsma@gmail.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jacopo Mondi <jacopo@jmondi.org>, Todor Tomov <todor.too@gmail.com>, 
	Daniel Scally <djrscally@gmail.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Antoine Pichot <antoine.pichot@gmail.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 05:18:53AM +0100, Krzysztof Kozlowski wrote:
> It's already there through $ref, no?

Indeed =E2=80=94 endpoint already references video-interfaces.yaml with
unevaluatedProperties: false, so clock-noncontinuous is already covered.
Thanks for catching that; I'll drop patch 3/4 in v5.

Best regards,
Robert
