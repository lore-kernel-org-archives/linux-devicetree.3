Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372928;
	b=qevHCfpcAgTradMd59DfspbmOup3x+xcGNeXxhEA2FJRVSwYC9/VD/PZRUAAaOLpgTha
	 rVKynb0UhxG634/c0ZmchoaQv8v+vyN94m6LLNmCBMRscI3K/QTCITnUuWw8b1kjNF9Wo
	 isNkufzqflHQbEn3lACaaA8ruadlRgit2QWDmrfUBGYKkleajSxp2G4VpOVa8yiiqubK9
	 gPD5/oF8gvDSCaBHrozl1PQVXUy9mKgqaw2RKhu8pmt1oeEINoHl+4aWN1FeqmWlMnvpK
	 oHeoKp2KPDmZ7cEX8Dxhu8P/3TlOhEBVB6fcRRwn8YQI85vsxdLeK+PXIlRHKUjoGug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Cy3j4N3d8UZNHbEXor0hEaz3Mjd33LXMOUmSCcqLQ/U=;
	b=Nq1DRLipivFujC5P2NYo3MOGt+7ROpzMkocaaDlVUDS06fqjU2Z5oXg1QPm6Jwvu8QCp
	 yfwOE+fGQD64+QX8NocfUBc+ndFbzVeBngKRE4VPdbFYY75hq9wptLKq7ron74e62T7zv
	 m6vnFUosOsLGB6+VF6sVUe/cIvLFLboj3ONNexN2wc/SeoRagE+QNBFqQxV7uP7Npz2v8
	 tuTx8gkOLHsBYcYy3TlyuU1h5qC0748BtzR5/kFp0jGvJGRrPhxy/XRGS4n2HEHDszxkM
	 7beEzxV7Z9ln/bAKATGjZsAKCq1Pi8BtHR2afmiVeeSa78zvpz9CFg1H5FkUgP9V4dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XiPEUWLW;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0085D606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 08:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0085D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=XiPEUWLW
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so360173f8f.1
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 00:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796372926; x=1796977726; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Cy3j4N3d8UZNHbEXor0hEaz3Mjd33LXMOUmSCcqLQ/U=;
        b=XiPEUWLWsmTGvkaxU/5ybtkwgW2Ml/SVOy3CZHqwXTA6m6g+AeOq4GK9GlQr08Vqri
         xTvaQkScrQnx0IMNhflZyY5WNmTKI2uthuaml7OfuV2ERfbS6ReqWGWTHhKsMMacnXlv
         G41TPHOMH2eOynh12CH71SH1em9PUf08Tcdzdf9Nxc144lIqOct+zvL3sGEhwXC69pp3
         i4eikEzjN6JnFU2AMVGy2PQ31YwbzWTS5gq1UuxvskwuI8ldR1ibTinHQpVW3rVxyaly
         0A5rvkH+TXJaIHCJruENyqPaGfElhM0ZoQupY5k8QOpnmOhYeTnQg2ZcMqwswjoSRCF0
         kKjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372926; x=1796977726;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Cy3j4N3d8UZNHbEXor0hEaz3Mjd33LXMOUmSCcqLQ/U=;
        b=hvXkHxH3YMZdn32/jTK0jkx+r49KSfUol+n8ziBfcKcCSWjTxPgKzIsYh8gwanV/FU
         +Kzq2cXCH6Ir6GJZaf7u/vPcsgX7QlC2enpq+q9eiKnYKPe7at483p3wSezzJ4Qvj1fu
         Tljv1jsTDziEZosx/Tz4gDIgHBntxzn++WN7LYLOHAxVnSRK8Ujnij1NZuYUwvTNUGyU
         tbWvJIPE+9oR9n+aMx9CNzK5jlxXrg8Lh4aeLkia/noC3rgIbRsUAf79eNSHL2c128Af
         xGDxOd27riL3clk/RQtsuJT1pDaI8XX7dcI+dOoOiTl+RpXo7Kxcid30uLWFlCLTldV+
         odug==
X-Forwarded-Encrypted: i=1; AL+hErFH44BpubKEBqQpObqjWKOd/H7t3YeOiSxxr+unjd7PRiyo8rRPxiMxkiscvXJurmDgZMcEvZr2HLJx@vger.kernel.org
X-Gm-Message-State: APuU4Z+jcR4vhgYzV9hQvJmTn6wyLY8FUv4Fad8excukPPXKpw4011ai
	v1RsznsAsz1SKm+WRXNRUSI2W/OKQMslZyx8vAhXt5NFTK4NTen6L3RAkWQa1u24FlA=
X-Gm-Gg: AZFdTZcDNtUmX0YxQaySTJIEPlaiCyr3cchGgaHFX8FvlTzUn5GX9vjmN0kfLPgwo74
	knwUmQzekPkK9Eu3mwfeHUgebPjyS024AHeGxmZr7vh37+WOztPv2nPZvtEO0sLLitts1SicH+d
	jkjrWEyrM2Ot9yMl4KXd9jUftm+2jgA+eAnENJ/OMdY5GYE/LLeYB/2hAuDkngnmSCDZ5jq7tFc
	qWAabf6EvUUuzIkQtwV6hjOxNXXm5Nwx5iYmsmPNgyVx4Ru0t94QQH2wom46OWAnYU+V4w8EraM
	E84dugxiGQpa99lwySDJZYjkbYzl6FgAPUpXmF/wllRJe8ahE+vRjxvOHWu+2T0ZMIPmVYGj/2T
	kYRMbFuxO6KrS9Yq1rLJ04DyPgdLsP6DNN+jeATHDiSZPKtxEMhjA/4M+gdvGEawzougoFrs9YH
	7q70urKaWlp+YRazERi0qap4CLoZO6PqWqIxesTvE5G0sKYsz1zvtSRhgtMuxF/ubpBPibv1Kth
	DMTytn5C0SuSzFrbJY/l63dYc6nXEwfv2u3swJypQphQ58q0f/xtGC4tI8K/g3Hj+N8QTZaORZT
	RsjaBWmy4Y3NyO0XAkt6r8rguhKvikMa157rrvgaeUFluQHhPRjNPVnV52a4UuUquemz5/jA0cP
	FbppDLvSChuw0S/A=
X-Received: by 2002:a05:600c:6298:b0:4a2:191f:7cbd with SMTP id 5b1f17b1804b1-4bbeb8776a6mr19733765e9.11.1796372926388;
        Fri, 04 Dec 2026 00:28:46 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bbeb6c765csm23827755e9.3.2026.12.04.00.28.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:28:45 -0800 (PST)
Date: Fri, 4 Dec 2026 09:28:44 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: "lianfeng.ouyang" <lianfeng.ouyang@starfivetech.com>
Cc: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
	Griffin Kroah-Hartman <griffin@kroah.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] leds: Add StarFive JHB100 heartbeat LED driver
Message-ID: <axJ5gq7-PglzWdlc@monoceros>
References: <20261204020702.3787-1-lianfeng.ouyang@starfivetech.com>
 <20261204020702.3787-3-lianfeng.ouyang@starfivetech.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="a5m2uo5dmo6ilssu"
Content-Disposition: inline
In-Reply-To: <20261204020702.3787-3-lianfeng.ouyang@starfivetech.com>


--a5m2uo5dmo6ilssu
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] leds: Add StarFive JHB100 heartbeat LED driver
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 10:07:02AM +0800, lianfeng.ouyang wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h> that I work on to delete.
<linux/platform_device.h> already gives you of_device_id, so you should
be able to just drop the former.

Best regards
Uwe

--a5m2uo5dmo6ilssu
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsSebkACgkQj4D7WH0S
/k5e9Qf8CUkhAsl5soaPWc8L5vwYZYVHjEliSZ2aGAL1gI8IIdThP4ZTjIpBf4/3
meEPaMytCiedFO4F8+bb8WLx8+Iu5YZBnnA1mhdehudXY0Wgy49f6xX0ALoJSMGv
JbMPny4XJNaisH9g1wYH4xLGKg33+YSfxCaEO13XhnfIzwO8rNzrXqOLuUfflmBv
s32AdONjXzKyBi6leanpdl8raV/ovXqlF6u42brLnBFuF3O2THWvwGosUXATGMwK
JZ6Z2Bzkw+KVzOsx/eoHULXb5Uj3VR8pV9My3Hu4GskZKRT4IBVIjHYbRt4YaoYY
0626rRccVC7fqUi0fldU2QtpPebDyA==
=BUh2
-----END PGP SIGNATURE-----

--a5m2uo5dmo6ilssu--
