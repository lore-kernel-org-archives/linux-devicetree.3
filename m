Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914600;
	b=krZnQ8s6GDPZEdNqp3iDZTfI4QL6+9Qf7SS8k7MGRahravddH7ClgRa/Qhsq+G8zCsx5
	 gJZhwM046IIa0qfb/sQ1FFI/0bRfJNKBYBmdErxeAy0ks65HlsQ/ju8disHepCvquE3vx
	 5iRZk5zGv1BEX8ahuAM3vvxGqqon7vZ2+0i8/JVGFHkjbjTDIbXvrDVdJuHxxRmWJmyBi
	 4b9B+QzDEEj//xpp3A2UJQjqTlhVfzWY9pOwCwTkP/qDQQsgkCmDaXk7h/qPD+IdD/lFY
	 2SetJwWNFS+6qKU5v2T7PAPOX7tQp/dHpqYpY5hEMFSj6wTNzD+OlAxp35uUP2Na6nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=g13K3knLzipp4RTRl/GnEndSXKAcissHua2V88+JtOM=;
	b=L0QD/y1mKY6x6kYPZ7U62MwbnEe4GOFByky8nfOm+89OdJ2WUIJQJHbWL9o+9jHvEIEt
	 ut0w7lJMrb6XsEdPOhPd+TRkalvcXQFUGDiJeIKBtuan4Ml7TN7SAmLuZZ4o2u3nnD9ws
	 xziApqE1pbnD7EJGabnxBWLGW7WITJiHI32jyWteHh4WAZK0R8W/4bQzWcyJMX+y7GAOT
	 9kSx4d80KBxap0mmZTf0/4yGDN8iH+bIoDWtcz0640+vvnlChWgLPZeWQpIKqIPKQVSMI
	 m3wG9fNFj2aRUeXlrdDH16WPWhbdDvO50e5YxAqrjJSFdzPzSJhz79qdhSIrzpPSq/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jmkrKIpn;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F00FF606A32D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F00FF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=jmkrKIpn
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so17555445e9.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914598; x=1797519398; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g13K3knLzipp4RTRl/GnEndSXKAcissHua2V88+JtOM=;
        b=jmkrKIpn5hO++jQykzl/Nx8N1Nv6qfYa9Bef2mZMx9g4tu9UFhJndpp/zUJAW3OD3a
         mSEFZAibHwMLVzTe8HMDmOv+c/lA++9jK9uCQJzjRlv/VuTAcLS7ShIfrOX16iREcz2b
         JT4KqfHeTZ3g9hTNAtvKncibNviWVAqURkcBcsX0wVdw3i2aEdGBgGmiaAqoZhh57wL2
         nk36CEv1LoMxfu9LhAAB34tUCHZJKpkCr4huOWu1RLyLjXkJvIRR9YsG5d7ztcEWOzwn
         qUzwVzfR2KD3sGR4kijJCwWCeXgv8iYtbG8KPbvVC913n46S6u64MF12uNS1Rmotuor9
         Z0Fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914598; x=1797519398;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g13K3knLzipp4RTRl/GnEndSXKAcissHua2V88+JtOM=;
        b=1cUCAHEcJ7To3tZ49mZUMqy+tJXnODr87efA0PMBQZev03EpIrDh9blq/0oT0uv4XM
         gzsqN6RQXcv4VAH1Lp7/TQZp6Jtx8PMT6YbuARFlqamDDh8Q/n4suw667hi9xawKAJZ6
         /7F+7XqfUpBrkNCkHsLyr5Fjrb/H3otCT/7rCPUwL4Hm81tA+5fj2Clv9YcVFcwFkxzE
         81l5wDMlTXGXmngbwOtRPsY73kSck68XT28zyZGzBG2jSTyY51QSR7uKuwhQ+bK3hAVf
         mXYxW11GFcWBBJHc4Z9s7ivvnG+b1v3WPa6cYTzkkbzz1zv8A+ORiF2DbhS6t8tzj5iw
         BWpA==
X-Forwarded-Encrypted: i=1; AL+hErFHq7xpz5D8CbJF8fkzZUNKDZFjrt+cimzQOmvy9lMZ3fCXi0gQy6pU7HuHrndoLNHJ8JBqsBRUp1D0@vger.kernel.org
X-Gm-Message-State: APuU4Z9BDq/9iSfzBGWBXgnu6pwyFdIk8E9OJyw0IpEetBf+vrtU6o/L
	aQUOka5NhHLbG8bMBVljIvSmrlvoeV9zJ+jIbpvC3RpCh1m0l/V4tRufU5n+ZTU/JU8=
X-Gm-Gg: AZFdTZdmsUkHocXwWwfuB/Eg/A26F4VwVGcHQXDSaAHSUzjRurNWNJHo7jINDD4cfm5
	aoTQZ7QXZ0bz4+qbt4U8tKM+z8RiS25q3EDmSltD8hjOQG48rSrQXLc7w96yBXSa7I02A2xQvMK
	3+MC66LAmw6KS0qjN0QBF9oibNhvqN36VPRBHd51VZ7hOsWMIwUdNCbqrn8DCvlp21h96G2H/G+
	clohpa19Tf5cIlBVMWb6+GE4Ld9WXkH6VNfKp3aYG8ioxgF4I/ENuyEKM8VX7+fJhT0p28tqi0F
	/gW4xdbZGZeLmUa9IU0bsO1eU2C8Ovif+Ne+aFUv1+km/E/zxcJi3LxGQgDhST4L1q3kgnqVRuy
	AgLfjZdgPxHv8/425aAaQvReJtoViDiU3oQrN8ykFGlXQlqfG0BUkVtBzQzL4QwGqRPtyd8e94/
	X7tM0mHiUNNYR6FOO/qDKK8sYWLvl51zbtI9nMpx0lxDnVNjiFpGU2QilknBGCJ4fchTMM9mBc6
	EmXszFwkmKdvY2rTQavkdPnOMr/mthjxFIJYbLIoY3NLLByGDmSlGn/BOm7v1sES1jerrS5iOCp
	JjZxoOHD+Jing53cj90tpvKDTwGuqSFKw87MYWUsHDOWMEcIhwfyewEgv8DowGPNYTlEbMNcE8w
	+i0PG0xQ4agBcnZ/orKnzLhoZKoL9/4S+Dw4R9RmtxeAgCk4KLF/cZMdBFQ==
X-Received: by 2002:a05:600c:8119:b0:4bc:254f:5e1a with SMTP id 5b1f17b1804b1-4bc254f604dmr9136265e9.17.1796914598367;
        Thu, 10 Dec 2026 06:56:38 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02e30csm73291825e9.13.2026.12.10.06.56.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:56:37 -0800 (PST)
Date: Thu, 10 Dec 2026 15:56:36 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] Describe the Amlogic S7 clock controllers
Message-ID: <axq9PXZ3MC1KNUsA@macbook.tail959722.ts.net>
References: <20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261123-upstream-s7-clk-dt-v1-0-95f46d67d8b4@baylibre.com>

On Mon, Nov 23, 2026 at 10:20:44 +0100, Carlo Caione wrote:
> The S7 clocks come from the firmware, over SCMI, and from the PLL and
> peripherals clock controllers. Add the SCMI node and the two clock
> controllers to the S7 device tree.
> 
> This series depends on the S7 clock controllers series [1], which adds
> the bindings and clock IDs used here. Jerome applied it to clk-amlogic.
> 
> [1] https://lore.kernel.org/all/20261120-upstream-s7-clk-v2-0-856cece3b9f2@baylibre.com/

Hey Neil,
I'm going to push a V2 of this series because I need to fix something
that just came up while working on a platform derived from S7. So feel
free to skip this V1 and just go straight to V2 (submitting that right
away).

Cheers,

--
Carlo Caione
 
