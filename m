Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726583;
	b=YJLrTttPMtAqEXBQxmXUg+T+U66piDsaVmh67bTPfIpi8qyWwYwq9ffoqkwTIloCZJYS
	 V8IOLa+jlG6bZX/v7cBbZl56YgrzoUSRUkIWq8nAyC6BnVjeREQszPfpyiQJvWlXDRa9H
	 3o6v73qP7zWBDshe8hW7wjp9IknezOdDXgsNtVQ1FV9B+jz5CJns6Q4AxajlCUVAgS5qt
	 wmmaOiSlByvV2dz5cLzzFsUj+nEs9IsmHbR7PvMzz2g+I5hurB+xb257dLF8HMDat/tGb
	 x2LiqLmGVsSJkxGOhMG3KtDN01n2FXqy7yf0JzTtq/OxwBmxbO+LH48Qrkf4GGL9zMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
	b=q8eM9YB54VxTmerfqnr/Y6JDtKkkhAbWFO0qqkqR3oYkTXEgf8d73+Cu+N5U9t2PecWe
	 NIMhyNhFTnyCC4mdb7QTKI6ZOmneUSZwC2KKLx6EnKEVVXiYIvRM8eFcjsIqfaGdHecNy
	 ZohpoFWisfOzY9L8Y1+kCYgGkQ3yrThhAFcxeg3Ack25+DIUjo/eK/9QACAnWaVTcf4DG
	 jqwnKn4Jk3sjn4zNCwHAzoIO6x4limzo5TmFF2Ru42OEOMZY91p89k1wSi4xyX7PzHgAJ
	 ce16F7CbJYDeoOSigAn+9ciKs53qOCkwNcILU2xnn7NYMiZxxL9BaUPgpcnIDHbbwPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3VmBrv6;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36423606A32F
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36423606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P3VmBrv6
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-389b2887035so469327eec.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 02:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726582; x=1797331382; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
        b=P3VmBrv6RFamFopBrQIjIM5hnUodHOjOBkH0r6Z7tAE6nUMHe26P2iO5XJ3BdQbDEY
         LYrDQ/HfJWEkOIGom0vlkW1RHsvXkzrz6vewt2rmx0X1LZqoXt4D5A7LurJDFZKsx6Xo
         zVPiydTvaaAAnG+to/nVUDkRXUS1AWj5PibMLwevAb7n3WM58koEZfbNFX2MqnhKbsil
         0rxHnDdbB30tJxEeNzbf4J1fmEobWm/xf2KD2YvpGCR0QzcXEMTysd49N5qce38SRGLj
         renY0Tbp/OFepez1SiFPbEGF36libAhWEPfKgKuEw5CsB3i//r0rync1c2V7L9O5IXMi
         zYUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726582; x=1797331382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
        b=lE1xEf/eezH1XuoIplW3TdMnBBvIXfSQRf/arX/d2+gIAIE2+93RfO9m78hSajs3zD
         dT831xW3KE36BUuShtYx95/nq5hRZH+z+/8ztvyRnEIxe2GPR5iD2nan3eHhS7c5XYi3
         IdeNRV1Yb9NpHVesixZujAuwRfxQ3GYhvT/44AKp7WZJB57SjsNE5RyvFZUjmHpsSjeN
         51iobM+iulPnLVjNdgrNlYjF+dchUNKhPcGTbMTMmITFOcXcC2dAxDab9T8z2qcmxoOm
         osKZ0B/pXobk7pXRFRH+2hi7ir5FiAtOJwTLKggZdnUwlIw8rHjhGdxqO+ARD21E2dYo
         Vfuw==
X-Forwarded-Encrypted: i=1; AL+hErFmbhBcEiJpt3lI8g3bB81U1uKMg381pyjFAXSeSUjQWrXfxNRvcr2bpiS7bAfyoysz3Tbzc4P67tAH@vger.kernel.org
X-Gm-Message-State: AB4q+uGNBJFYQLWXqh7AgrtUTpgKi/cXzGVh7IQ12nPhyQozchfNq8CQ
	W/gg/k3eo52sTOQ21CU6JQfhC9vjg2QMHZxNfGzkFaF8N//YTtpWYUD8
X-Gm-Gg: AZFdTZctZOalcNf5dgutVFxDhnChsB//FXHHLq5OTz4f1g3YwPOWo3xi57R9+PzMgnk
	7KydDsbk6XpWNtVQ+Vim2/UHKpqi7I6ry7D68SHfNKCy54gurBFfWtskEmC7s+IKhNRq0AtB1Nv
	3xmIkOxl24G7UMc5n+1FwUf8Mk3b26lLBnJVdAEtgiT2vD+cz7YXM/bVY7b7EqAMaHUMy/f3OdZ
	iYsnGQ/+WQpc5YRBBZ0URu4faZ9G0OxtZtD5PCcqeOotEgIV01QJisfMnKUMoJd1jmRPgMfUT62
	O2OLAd96bxac63b6K5//67AnBYDkgmiNWIao7NNJLbE/PDQZqd/nU9QEBb2Wk4jWEvE9dO+8VMZ
	KqRDwe/IiAWYKUsXZb/MhM6HnIqt8EBH/pR2mrdgdtt0a+Ivj03c7uBTmMhrIIqJE3a9RAnRzAp
	YZLp6zCHAys2txr9ZDNdGgBg4MwcjNss76JmNrmhGcFscA+ivX0/eD0yL2RlD7gThpi2x2/6Rek
	o7LOqqC9HUBaKXF7zR9ZbuQjU3aft6ENXWFgYbN8VFTVgNaMaYUQ+UFtUmcKJ2uDSlMcXJGKP7h
	9+lADArnAk067tWYGvcb0NqLCRv+7d2Z59r0JH53Eew9lvMfU4eM90/qY+dThi8fLH0ys8qtCrx
	YbnrdZ2irI0mCE49ChRXZrYDVlqlcr0yR07zi9CWTIyrZ8EFU
X-Received: by 2002:a05:7301:d18a:b0:36a:270:ce76 with SMTP id 5a478bee46e88-387521b6831mr13664355eec.33.1796726582247;
        Tue, 08 Dec 2026 02:43:02 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:414c:837c:494c:f447])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm51227157eec.20.2026.12.08.02.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:43:01 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Tue,  8 Dec 2026 07:42:32 -0300
Message-ID: <20261208104234.386491-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-6-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org>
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

Hi Alastair,

On Mon, Nov 30, 2026 at 12:16:19PM +1100, Alastair D'Silva wrote:
> +		usbphy: phy@4100400 {
> +			compatible = "allwinner,sun60i-a733-usb-phy";

Following Rob's comment on 1/9, I've prepared a revised binding
(not posted yet) that requires CLK_BUS_OTG for A733 and keeps the D1
fallback.

Your DTSI already provides the bus clock. You mentioned in your reply
to 1/9 that you would keep the D1 fallback. The compatible in 5/9
doesn't have it yet, so could you add it in your next revision?

    compatible = "allwinner,sun60i-a733-usb-phy",
                 "allwinner,sun20i-d1-usb-phy";

I checked the A7Z and A7S DTBs against the revised binding on top of
Enzo's A733 tree and your 5/9. Both pass dtbs_check with the fallback
added, and both fail without it. This was a host check only.

The bus clock part of the revised binding follows your 1/9. Would you
be happy to be credited with Co-developed-by for it? If so, could you
also confirm your Signed-off-by?

Thanks,
Vinicius
