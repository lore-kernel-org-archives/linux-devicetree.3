Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199151;
	b=SEBZl9jVYDHjQSajVqQMy1xdMn+RZWWvRjMGtKWAqEDbLA2QFgH4LjLEy61+MEqT+Lke
	 fTVi4IrchIi9gwOWrERggUcDmVjdr2rDtn2P6GqNs9Vc4GeKyxc0wXNjkZ2U/4fO6cFaT
	 SHTqvoYlBuhO6funSKbzhpY34IhJbuQ+Q9sMWhDjNrkn8rlm71ToweY5UBVN9HiWKhpfZ
	 dDV48om9333KJM4OIIytavFYfQjy1aNJEcWDVd3LmNeZteka9F1zUGfztu4UN/5zxbJUS
	 5wzGC7awrKyam9imGrpuIn6nNWz26nrP8BIRTyEXPOaTJ3E1lu5B8nLszSPngsFEVbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199151;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0HIo4rz8axlN13jY68i+vELhbg/704KN0U7GSSgJ3SI=;
	b=jdh+baOEVaFxg0nqoJbajORi78N4AiFubRa1Hx7QDF4k55PZq5o8wY72dYvmgUIFonel
	 Kwb+OIgFi6XJrHZvPfLk5bdAA3iAojQ39UxQegvagueUXr4ujwTaBCgmyTFzrB8QAxTbn
	 ounJBL47452gKA2P0Wlf2XeMLZWU4/aa/nkiiAbHGjLS7kX80X+wrFc9Pr4b02P+f2jAy
	 p97DKb5Yc3YdKlDuOScA9SN/Cpd5w+ymG9C1SFAlRzbCiwWbl04QcYua+98ei9x6TarEE
	 kbK313DcNPE5c8QAuK4NKfFGpzOZgGtfv9cJPNaBvajzwHZ02mSZxg+uxU4IWrVvrxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDF5606A339
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 08:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DDF5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4fb5d96b3so196598787b3.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 00:12:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199150; x=1796803950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0HIo4rz8axlN13jY68i+vELhbg/704KN0U7GSSgJ3SI=;
        b=LmwtjCOBh9ezyreY4M5kmMROSAmh8Nlt8I7y2ttJqyFqAbyokVHCC2HYUtu0tbtm6x
         9bxu1uaU7AJsotJ+H5v8ml5KYQ6ZFLHqEoipIbWvpDHzsWpkLE3ym+Mh9PliTTfr5KQP
         4b+6vNIBIDk+yixU13Mb53gPQeWYkYK8IbwkXEkg6EtqTq9qkvwnGxu92EsjI0Xjffxs
         8v/6Ixdu+KHD/K2BNZd6PL7mopCdJsZ0+/TpBaBTD48LOhbqoixi/dub4xSBzhfmgkXR
         3tldUE4ocTsVipm9Yed/zGlH15IjAozf4Lr01O5ncAUWJ9J8BKOQdtfE/9zvznn+tfB7
         ULIA==
X-Forwarded-Encrypted: i=1; AL+hErGSilTQnUEU+0WnbuSBkuaCmrk1Z3IrUXey6/43hNZ5ssPqJ9Bu8lPSAvynr+OL+kkO5cEyY3/GYi8F@vger.kernel.org
X-Gm-Message-State: APuU4Z8W/Dwu0zM248Ob6ZmHTApquWuoOSVsHZdwlv6PFzhhPSUbA9SC
	Tka4V+XrzrfXdL2AzyjMxdNfsyTkllMP5kZhQ2zdXxKplWAQ4VbWBsrW
X-Gm-Gg: AZFdTZdfjH3G3RiDb8w6uQXk8jd2mcMN4Vj2iRt+lpA7gRt8NqqysrcS3lkJzBw9ciD
	5Dcw9JI5d40v7f5/DTsbiwCSYsntmyp72UfyeTZF9Gh0sD/cKlpvUDbeEC5nfu3X/mhLlO5RB4j
	/SGzjd/H0QfrOv9lLrLEUzvhRWzoQ96QIpGUU1XK0rl5FF/p4X2Q20tfjfmMmlvVyMd+sRgMYEE
	iFx/au7EqK8q2kZXLFII6wRyw23gFv+j/Vsl6qIF9BJz+hc15Oxi96FyB9gFeX5rBloEMXc7uGv
	/oH+050DVdH/pGccN0YeuvUNQ9qIljRp1QrRd85EFgZEbfkARL5TpPuAPUHLiM6Pk83F8l5SY7E
	2ffK/ZfcC/WIfhO2lUUU6SIPzXx+nxMCZpLiHsaZQKAoCBE694uyo4JJgZxsbaTcob3UOmAe7c0
	DO188tBlyk74VzQsI6zFw+Hu8je6Dn6/KyoVlOgLNo0EH70vYLGyEFPAdnfQpcy9Ehy2wgVBGZT
	zxKeeSCM63ShCKnr6FzNY0EmyHZxhwxwHcTXEA21qkhy4qGNJrt99AsWXiV08aVwCYbt7SwW5FX
	Oiv64DP1E6cnicdE5E0Gb7nc7JIMbHV/G7/+UeLuApEAkCwdQwuVT4xirAbwTxG6uAwgrGtSlEE
	UBxY+a9Tj496Cj81tQ3QWbUhTD5e0MV4=
X-Received: by 2002:a05:690c:6e8b:b0:8b4:c69d:17e3 with SMTP id 00721157ae682-8b520501322mr164572607b3.32.1796199150350;
        Wed, 02 Dec 2026 00:12:30 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52034f7absm154405927b3.41.2026.12.02.00.12.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 00:12:29 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: sashiko-reviews@lists.linux.dev
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH net-next v2 1/3] dt-bindings: net: ethernet-controller: Allow a device-specific nvmem cell
Date: Wed,  2 Dec 2026 03:12:27 -0500
Message-ID: <20261202081227.6384-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-245013@kernel.org>
References: <sashiko-outbox-245013@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> For a fixed two-entry nvmem-cells property corresponding to the
> nvmem-cell-names items list below, DT binding conventions prefer an items
> list carrying a per-entry description rather than maxItems with a free-form
> description that enumerates the entries and restates their optionality.

v3 will list the two cells under items, each with its description.

> Does defining nvmem-cell-names as a positional items tuple require index 0
> to always be mac-address while leaving index 1 unconstrained across every
> binding that inherits ethernet-controller.yaml?

Yes to both. A fixed order of names is how bindings usually list them,
and on the SF19A2890 the MAC address and the delay calibration are in
the same factory partition, so a board with only the calibration cell
is not expected. A binding that needs that can allow it.

ethernet-controller.yaml cannot name the second cell, since the cell
belongs to the device, so a binding that does not narrow
nvmem-cell-names accepts any name there. The SF19A2890 binding narrows
it to rgmii-delay. I don't see a way for a device binding to add a cell
without loosening the common schema, but I'm happy to follow another
approach if the DT maintainers prefer one.
