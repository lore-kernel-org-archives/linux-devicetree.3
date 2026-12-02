Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179395;
	b=vkaxW8k6iZP4kDBK8bh9brfxQJY+6trN0klABgU4sGaAIiJFoWAKWlTM0ZKn3ThQBYwB
	 1vJdlBQFxmOrOM44l3Zuske+sxteRmOnSVJGSWQzU5sQLH+YV0FQ3jUG4VeS6uC8ED+B+
	 vuRS1mcgWfMUCvUz0bZIsLirTlhrqvDDyvU+4pT6TVFTpItwYY/gM8Eaoi6bDaoFpMFq/
	 OaFFGkfhQ8awRSBJm2bWYHRcN1IJrVCGtf6086Bm26I7bVUP8GNAiEdpiYPCBSsYrRgy8
	 Xe4An0t0di/9EQZdalPze9enCRDrRPpIUj1viCBD2UneR9W01M1PEQRtPIbHgqgUTzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Transfer-Encoding:MIME-Version:Content-Type;
	bh=v8gflL3kbdD5oh3Q5+DO5LDa07H1vJieSKUhzUBKDok=;
	b=rVCxfzN+pjBNcyD77WYQy4Khyr0pCLEmoJd1YNz/cT9H3jshSCj8JHPqR0NJa4sYCRsK
	 fH/cgOMGrbrG3CMQcZo+vQ7SKBcuajmusf7SSTw0cUE+kZvoVVDMGSrzHdGcaN+zexIAv
	 dRqzgg+k0UKW3GQ45WNQDdUvS6YOyMVBgMCm6lk3PQwRpdy4A5nngveNAorJ/mFUZWcla
	 hjP+RrWe1BQAIDSDHg5AH0rUJoab7AQz8EGwvA71Ae7YA7VUnm7I6KJXXs49bFnzfZZWx
	 QdBSQwKuM6+GD/GiNcCQ/XVN9+jWKXLJWiGiOzW8ol2VDsWDZf3GnYuKKvLnXnkOqDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwX84GZG;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5415C606A33A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 02:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5415C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwX84GZG
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so85543805e9.2
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 18:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796179394; x=1796784194; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v8gflL3kbdD5oh3Q5+DO5LDa07H1vJieSKUhzUBKDok=;
        b=IwX84GZGRwlz5fWYnqai0FwQn8qg1jCPbTELuXbisz7ix0tK7AUPoGVrCDydlZ9hVb
         v+Xo0V57iqVLZC7TEejBCUUSIDQfCrbi97nz1HOVSGXrlgVHYCkLvooPEUXXQowFj0hZ
         FMgv2J8SodFuUevbNOe+yElZ2zTpyzS4wnYbrgUoCTNp76+uLpf3GBYNwwlMdnmZk3+N
         DwfY0gCbD6DVShF8dIDR3+/96ROgEaHbv8KYHJLw6GO1Pz+WOORmn1tQERCCyZOg2FOu
         Acm4C/Vng1puhv/XHdd4TD7sqm/BrN4YBCZWWjwLGyLqFxUGxpOEip6pBqdwVqmD+brp
         qmkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796179394; x=1796784194;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8gflL3kbdD5oh3Q5+DO5LDa07H1vJieSKUhzUBKDok=;
        b=Xy1eaeltJGncJ1aesdFiGjUXboPWGnq9a2G0I8BPcIm5+u0E9Su4TojhaVga0WGhxr
         Mjfixs1CEQSfTefWxDBHZw+BwoPuUHjviz2XYvGfAs9ECwenzxKi+goS2l0M2cuCepDi
         4wr/BJsvaZLKnWAASsyLpiiBbOIxOBBoC8zQ+sXULpFP8EP+pID/uSuFJp32lygCYQj7
         6uR399vjxTdhTouIVBgv8ghYMa/0/LLUYaEjf0MoIuRRUs2yF/RUMWqS2DBuYktwChnV
         4ayrYev3Jwhz1iKgyNwAkv4Qp3ubSKdzCUpVZxPB/QtFVCnm+k3xT1nEaL9muRDQ7Y6q
         xehw==
X-Forwarded-Encrypted: i=1; AL+hErHd7kmIu8mXQ8pKSUvQnFShEIEnVGJsM3wNL/59sBVm20hBwy10cKV/KF8ySmiyggRzvnN7pAxIqjpW@vger.kernel.org
X-Gm-Message-State: APuU4Z+5/AwQ/0JefWFXlfA5gITI+6JZd45BKyHd6doHOsGyaSTBGm1f
	cBIbYpYrTBFLs3pNCrIRnt63lRPc+aiAPAlTfOHmpsEPCOadDdx7oGcV
X-Gm-Gg: AZFdTZe+nVe+bzn5AJ7RI8usOTCv9kMx+KF9s7H9/xJobdVnFsKabra9vctt5yKxDX7
	xbDH8wdMULdDImmIMzEukd5u1hHHw3NqKsBj0/BmoqpKP7L4iiEsvby0+9zgvui22lDKs0NYDPm
	FaybNNDBZy1z7Ws7p6+XK+XzXBsmFp26zIZ7ndjR3g9pdidRxF2FfhvcSwEae27ODN17kvp1Q68
	AA7F2YV/HrJo8GCdKnD9PjG6OnwNUlTDLEzQyyKRmToGGLw3YdNhs8jrJ9nIKy7Add5KvHxiJ8P
	qAKb70sbaWHf0u1OqcA3pFRkuV03MP1tr4iRHfuedsU6AuLvGJsX7peCPV/1k3AXNY/Ii+wWueP
	nErFI8a9eJ8OMZHULfpCfPIhCwISr+FXMdME22WaeiiSFoklKDC4O+YS+UOUomCfMPU/yyUq8ls
	Wop/KN8+PgQCW5B+oEnuVa7OEFcD5bufnwcaYsk776M2/9HJb43CMRGfu3IWG8SksaPf7ioZGVV
	0iSnwRwjTBZC2XUxukt9n/jAidyX3t6U9sgDDO1eDpiDD48OEkz8mxZvlRET5QVpsRkEOTqiL9Q
	bUfxTaHuHWnjymG3zLHfXQYspKjt8QKK+BwKmGkMZiY039msvZdE4uYumT03hm3bx7A4c48a+UL
	5tA==
X-Received: by 2002:a05:600c:6219:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bb88816525mr768962195e9.19.1796179393604;
        Tue, 01 Dec 2026 18:43:13 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1108336465e9.14.2026.12.01.18.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 18:43:12 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Linus Walleij <linusw@kernel.org>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Hans Ulli Kroll <ulli.kroll@googlemail.com>,
 Russell King <linux@armlinux.org.uk>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH net-next v6 2/3] net: cortina: Add CS7542 CPU network datapath
In-Reply-To: <8fc46e0b-0b85-4bad-9c78-58cb5f2dd2d3@lunn.ch>
References: <20261202-b4-cs7542-ethernet-v6-0-a8c1905efa9f@gmail.com>
 <20261202-b4-cs7542-ethernet-v6-2-a8c1905efa9f@gmail.com>
 <8fc46e0b-0b85-4bad-9c78-58cb5f2dd2d3@lunn.ch>
Date: Wed, 02 Dec 2026 05:42:58 +0300
Message-ID: <179617937855.5.11721813140107507027@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="fixed"

Hi Andrew,

Thanks for the review. The Cortina NI has one MAC_ADDR0 register for
octets 0–3 and one MAC_ADDR1 field for octet 4. Each GE port has its own
CONFIG2.mac_addr6 field at 0x18 + 12 * port. The vendor driver describes
the resulting address as the source for generated pause frames and
the address for WoL detection. It programs a separate, full-width
FE AN_BNG_MAC table for ingress destination addresses.

The v6 CPU path classifies ingress by logical source port. Our
five-octet restriction came from programming the shared NI prefix for
hardware pause. I have a candidate that allows independent addresses
using eth_mac_addr() and leaves hardware pause disabled. I'll test
arbitrary addresses on both ports, including RX and TX after changing
just one port, before rerolling.

I've split packet handling out of the NAPI loop and addressed the
declaration order and FE return. I'll keep the ndo_stop callback's
required int signature. It returns zero after teardown.

Thanks,
Fil

