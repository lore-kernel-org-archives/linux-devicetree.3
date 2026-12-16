Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440381;
	b=YXXJcBH+y9vx/tj/e3WXXUgT2lSAGGeUYFZZQQocFtKlM7PuPG7POIpak2f1UugHrNcL
	 go/8THcrBFoe01JdbLK6vCNCfUoZZwqIVcmblHK+G8sH0LV1bnd8o0CDwBW9TUGSha66U
	 1fuzuu9ohaobQScREOw71asK687uqKEAY6v3JOuzIhfH6NwI+R70Qf5DzPpBwiT6dvm+M
	 KQ7CMGLwMddZO613xMnNs7Snzue6epqDUlANGv5OBypked12QnhiDVFq461XwNOPIUl7A
	 XMcbO2ApcY4zDjaNmWJWpdrvHpz0j01tXfBRbi7fnia69OK78f6S21NyQgylF8hkcMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=QeTk+zAVG9gJ/bXXnFlVbKNwipknNLy3jtswmlBDZuk=;
	b=yhmXiyC3ny2vDYBlz1NXgiWCl8zWL+WQljmDMbbpMsvBK1uFVY1sItjLZwlvHIJvMYAG
	 LYDsITmagVSHcy2of5f9xYs/849OAHKmGsPvXe6/Kd5MlM2qpSpFb5fsD8LhsVNSNjZBB
	 AH/rlzZ6Owwvz9RvLlce/h3z3URcG4ktlIQLd2aKV5le0t4IBiGi+QEgpmmBlErBRT9en
	 EO/hUt8XyqwwQgNYCKiCC8O+D3Ki4VO/kSCj/cnj05YEYqb0Z8kJ8+MVKuyK8qiO/tUB8
	 1DxyjR4U+5bT1AZZG/9TflM5DBwMP86yG6HttK5yX50Zxffudup95AVlul9YinnXigA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISrBu9CN;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF420606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF420606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISrBu9CN
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f156ce1844so272757b3a.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440380; x=1798045180; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeTk+zAVG9gJ/bXXnFlVbKNwipknNLy3jtswmlBDZuk=;
        b=ISrBu9CNfO4veK20gFGCSzJxFN2dDkrZ0nz/helaZkefIi0ULK65jvLlN4S+sDXJAy
         QlqB/I7XHQ9ZGDWgRoPbATd/YPaUiqXNa9u6y3QlZkhTCU3ipwyirwGr0egI+Ee032A4
         0X7GegqC8IzP/w3S29Tj9ZT9JDsm3YwAhGMY2NpkgJpXBNAVfwKWRDBeQT21tOI3iwTS
         IlCVu9ApqT6dh+RJydWXP+fMbXc5DEjA1gTdUoVz8GIgB4HxqEqBpO7GR9t18fcgGtAs
         HW37dZrcaM2pBZGKm5TqTwYlhJJQD0K/DCjxKpUJH9s32K89tnEe2is1n6LWwHCag54b
         T/NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440380; x=1798045180;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QeTk+zAVG9gJ/bXXnFlVbKNwipknNLy3jtswmlBDZuk=;
        b=QG6PG8aVlKbHD1Vsw0QSEhkQE/wORK01bEsS/ynoOUwtFBcUmoVE4anX/bip8X2oMH
         sqMIFEIabzDkLKQB/S8o+Qrkg3CIQGmc2Q88BX+vMavzCzcshiAaq/gA6xSPOxa/osMj
         6hI1Nz9/+g61RJdLfJheU8uujSLvL4ad5Qt9eaGBy+yYLgLGN/nqIqRW7oyZSfcW5sGL
         L5WdYo+OlyYcMhBnDMqlorqO+rbZBWIJO5tHS+3Kc9awS+cm1Mqc/c+Gln4G2vXluzyB
         eNicyl05RDl3SWVOKk0Iv3BFSKHXNs/+w3h5qCy0/iVJynlZlXYelNxvwyT5iOWwIwUO
         vv4w==
X-Forwarded-Encrypted: i=1; AL+hErGkkw4cUJCShMnwlLeNcqqxiJQRhNCj1AS5STeSNKC1CIRjD1WXiLqNd651BHhFntZKfdMYTvWCgbCh@vger.kernel.org
X-Gm-Message-State: AB4q+uH+vlSAp6he+L2eN5HHVkxoKK2LxC7/I7EQOzRpvaPI3qPAycrl
	ekFuSBMICoks0dqWPsL/+HTJmj0a+3JPaBNVptylEO9zr13CA7OjD+Q4
X-Gm-Gg: AZFdTZd5LKeWJkP0ufl3V47TOjca+IakLODrnYpf49L0/PZdWKpnd5WO4Khr0AeeTQC
	OOHzJGodUU6tfPz47Bee+a7HCR+bgjOreKyb3U81yDHX5j0N23y6GY1eX2rSJqduI5L8et3SGas
	dwZZnXZBROnQJuTGDBlMeNpkWnUs8Pyb5aeQ0wfVoe+djEDNCgmp/EPdvFXlp5gJxk3gqftERbU
	Fe3Ud/96aOfj++BwUkHteQvPgDqqDAqXkYaVUwcqaw7xD7nROrWrZJgLfxoGlmj1Utrt3S1QNNI
	cAQOl+eiJAeNg7na8KGNtLzJW1NPTTyBfHpgT0dNnUZwhbqKZUac+8cqBMqNaybofXI1f04OtAA
	m+VDRTB0WpKCzSyvjc6qL4Gqd+ebcYCDUQxcv0V/xnQrM3LyDBJnTLUgH5Fu+TOPZ07/ptGKbK1
	bue20rsj7mPINMaW+9NAF0q6LMa+fvLXtSs+MviXF/YtX2nS8aiYMxJ3Kf+moMqqG1a0GPWNIpn
	Hvn2pukYSXvdGG2xuFE71LObaA7MuMMl+gVuTEY6/rBDunfZf7nMCTTqZQBJ01prTCoyr/d//oR
	53IwjfJ1L9NPLLXrz2YFqmPmYzrYI/Z7UCJOQhibFnroW+M=
X-Received: by 2002:a05:6a00:408f:b0:8e2:a5ee:b3bc with SMTP id d2e1a72fcca58-8f08c547ba1mr2780461b3a.19.1797440380039;
        Wed, 16 Dec 2026 08:59:40 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703654sm5984035b3a.19.2026.12.16.08.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:59:39 -0800 (PST)
Date: Thu, 17 Dec 2026 00:59:27 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
Message-ID: <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:44:38PM +0100, Iker Pedrosa wrote:
> 
> Hi Jiayu,
> 
> I have tested this series on a SpacemiT K3 Pico-ITX board with the eFuse
> v4 series applied and can share the following observations:
> 
> - Both drivers probe cleanly. The eFuse banks holding the trim cells
> read back all-zero on this unit (which I have confirmed to be unfused),
> so the driver takes the default-calibration path and logs "Using default
> temperature calibration" as expected.
> - All seven zones appear through both the thermal and hwmon interfaces.
> - Idle temperatures sit at 34–38 °C across the seven channels. Under an
> 8-CPU stress load, all zones climb to 41–48 °C and decay back to
> baseline once the load stops. Repeated reads show no drift between channels.
> - Regarding the initialisation sequence: with CFG bits 25/26 left at
> their reset defaults, the sensors sample and track load properly on this
> board. That is one data point suggesting the downstream sequence is not
> strictly required for basic polling, though it says nothing about sensor
> accuracy on fused production units. I am also curious to hear what
> SpacemiT say about those bits, as understanding their purpose would help
> settle whether the sequence is needed.

Thanks for testing both series on the Pico-ITX! It's good to see all
seven channels track the load with the default calibration.

SpacemiT confirmed that setting CFG bit 25 enables auto-zero
calibration. With bit 26 clear, TSEN reports temperature. Setting
bit 26 selects an internal voltage for debugging.

On my COM260, bit 25 was already set and bit 26 was clear at probe.
For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
TSEN. There's no need to toggle them afterwards.

Would you mind repeating the load test when I post v1?

Best regards,
Jiayu Du

> 
> Tested-by: Iker Pedrosa <ipedrosa@redhat.com>
> 
> -- 
> Best regards,
> Iker Pedrosa
