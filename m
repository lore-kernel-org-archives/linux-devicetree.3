Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315117;
	b=3nYdr2CXledEy1inJIwYGylvh7xnrZeTsXKWUtdd1AKwh45wI71Z03ueFm0MoA38Kxrq
	 +8qKeRMxQEJVXAPixqg5HqRYrbFQw+QbEm4ZFALGS6LLp9v47tetiO/xfgOPlsI/CBHAt
	 ifY6cMuPjCZVUNczuDVbQ790SiSLF0i8bkaMED7taqq6mgBEcCpFoCZOnGuMRd4OpXEpO
	 3sWMQsGZne0G+SZUx7K8suLO3qD/6ZkJjD3ws0z5C72S/cpBaTlQxjLCog7z3+0jY8g+U
	 UETqPlKJfB5C9MM8pn0XbMAl0VfqDnLNOiSxSiKjIzll6Fdmd0k3TDdKckssUV9DjAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=ZUesBoVbpeQldSA4uYXlwHLuLUf230sPKJckk0WOtkI=;
	b=Ksz2NT312oPYXVnvDbHf3O0RRCbCvY5XnRi6uTR1Edb8fgiZrOpL+fy9zILS3Ap5KHF7
	 PoKweFQ0T4UoFaeNgtAHRQg7xWQWMmshJTrT3ldroTTCYf1QNwl+SnLB3sbnQsob7TlG0
	 Mo3Aw0S+exWsfUrOKeqewNBQouYzc57H2sUAfUtrG14B+QlmT5qvdeUAJnW6d5+/uT2jv
	 +/YESMrNvvT0AwX1nIXxj2wdLteEHEvBJOnjCW3YZuVJKvCgg+stjWz9MUZgLZvNhWmIU
	 cDzarP80eT/EE80WwBZNr00KMtxz96FhAv98OMsrZQoe2OFbctKnvbISfMnhmT5livw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSDp+us4;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91840606A32D
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91840606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DSDp+us4
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5ecda93627eso4704750e0c.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315116; x=1796919916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZUesBoVbpeQldSA4uYXlwHLuLUf230sPKJckk0WOtkI=;
        b=DSDp+us4/ZgQsHt3Xc92r665AP8ahLxh94MhhyDaD3rPX1RbKrGCtYPQw0Ppjx50Mv
         I58ezlSSxVdUZneYdw444AVD97S0OPiYnkZaHVGgMLRnWygtjTCxX6LUYRJ/Rcht5IZk
         XseswqB3AfEk8kN9JGf1fIznata6mFjt6daQEZtnw6Bg0r37DDcJHuk7ILPOPfBAOZXS
         y3XxHMVp6oxp1bkxzqQFl8AcVoi4bdC7yvcXGXzLtrZT7DTwfPB9F7HPWcnZuH2IPh0h
         Gcmq3s8kJ2n+Et2mw1SZ/9lYa7TKYpuRTCv/QarwCkq1HgaOUP/X9Ww8JzVhIpRZbQps
         Sjmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315116; x=1796919916;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZUesBoVbpeQldSA4uYXlwHLuLUf230sPKJckk0WOtkI=;
        b=nrG2anbAabTILFxfuUPoswaAVC9vHgvemQJST/X1SPXdz/TMnJiq9R11ynBr1OLNSZ
         2qg6qbdegpivSjq0zqW7YXVc4qfMslgBVNYeudMsbmpnqYCu8CWF8/jGazHUIE2Rath5
         Vj6vVpJ7nBnXs+xA7JsfMM+XBIAzWmHdv4ztqYur3NGV1bA6QOtoLtpFDR3IBXhpLo+L
         48HeZDa+Wm0VNaPWa7gtA+qD8Ve9lpw9FzqJRa3EiQJ6XrVJ3k8hqfK0d1OHuVFlgct/
         koWaVwZa55faElI3BAjVwXsMGYlamf09xvRc402L/eAZNzJSC6YahNoJwtZW0VVbGjP5
         Y4oQ==
X-Forwarded-Encrypted: i=1; AL+hErGyAisEIctZOIQ7O998XZ0nhbZQAeP2/Kk72iTIBEQA6Hz91RHCdylqPXqT1xxsOrIqVsua7MUQz8XX@vger.kernel.org
X-Gm-Message-State: APuU4Z9rG90Ka6vk+M8DO+VruE4Wf9yaoolgMJOJLq+1Jy2ttfEg+azL
	61ONZEqNynP+meiERtxgsvag96rNQ+H8OrPyiBLC+aZpQawmqmQR8F7B
X-Gm-Gg: AZFdTZeEBrWlqH7IqpLTPTBudfQSsZDvss5iP40RL36UoaQFvFQEJMU8LhoiEe02hOD
	idPvDCHhf0esk/iUeusFZPI8BsmwD5W/fx/UviaKoIZCxEAxVJENVfDBos1GMxlUTR4rDI/AWmL
	mk0uORLXUVTHrg/DlMeALNBYpRHtIwwIILriGmp1Ec2IjTYiKp9oLdebUBg+UjfyWi62Hq8mDkc
	oXWVXxSoWNYzXncuA71HBRVxJFP/52OzJplYL/M2yhsX6qelcuKf3omsn17pYTcEK5v+nNQ+rl0
	kmbLNSFQZfSVEINqxj7wdvoOb3ayIM8INtTyRiQLezOr7Bfx9Qr1gTOk0RwmhzujRIV5YxeGE1E
	af2t3Rr/lqhJ7JwbP6J6fQfrDM5WKJ3VvK3vVunY89MURD5q4zG3zqKudns+u65xG7MvAOJo1d7
	QNO6h3fnEczAz3d4qpqNCJQL/14knDPTv2G4TYo0+/XcEvWzulMp+jpBwjFCGFD0lrwyy2oYgGX
	6/65VGJxzHdafRg9lh7XEznAbA3jiMbu18hopCykX5HIkk5VZ7lxoRcK+TFp0+CmsXy+mg/lCuR
	6eSfZeMb0JKHAS5/ZN1xvE/IOLOWuJPx7OlIOAGlwrbsPBFY8oeLjgm+CrOjXp+YQRtlijG9P4H
	8KekX
X-Received: by 2002:a05:6122:4686:b0:5da:9b81:1aa4 with SMTP id 71dfb90a1353d-5ee8ae8f5d3mr26736936e0c.5.1796315116559;
        Thu, 03 Dec 2026 08:25:16 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b4335e1sm43471540e0c.1.2026.12.03.08.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:16 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: wens@kernel.org
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>
Subject: Re: [PATCH v6 3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
Date: Thu,  3 Dec 2026 11:25:13 -0500
Message-ID: <20261203-a733-dt-v6-10-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v64Z4ScPVdZD-tpQLUaPHDXo0yYSAmQ76eeb9gfQ2B-1Jw@mail.gmail.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-3@gmail.com> <CAGb2v64Z4ScPVdZD-tpQLUaPHDXo0yYSAmQ76eeb9gfQ2B-1Jw@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

> > +                     reg_swout2: swout2 {
> > +                             /* VCC-IO to the console and microSD. */
> > +                             regulator-name = "vcc-io-card";
> > +                             regulator-always-on;
>
> Shouldn't the pin supplies handle the dependency though?

They do. The PB, PF and PH bank supplies and vmmc point at SWOUT2,
and sunxi_pmx_request() enables the bank supply. v7 drops
regulator-always-on from SWOUT2 on all three boards, and applies your
other comments.

Enzo
