Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797115810;
	b=WncQdCyQO2qk9oc9dTGQ6xbVkvghKxomCAO/0CgpTGTGdTHQ1Sf+Z5EmCXvjsZ3yxw0E
	 q6e+5mCoJqzg90P651PEOEpzrn5fS6uTKuwNkdVeOIUSKfEDJWBHUlZ3zksiFhI1suBNL
	 DSPtDZu3xPR94nemNL0gGcd1kjXVnVT/KPKQOpyf3Fu+/ibry691ZuSHyi/C0nnnZmZqP
	 ryO2uonIsI3rkBecvclPpnjtbY0JNfSi7JtN2mSoUmtnVrQ3tZnO6FE0vBWEH5ec9M1eG
	 gS4fbeEUg4m+ravPv548r5LfNJ22o/RZmrUmz0zdH5zETGajtyHIZ30tgUk12mikJ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797115810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8K1AZRn1BWfQZ3XWDozj35m9EJ7HR3kwFhRU6A+I0sg=;
	b=x2kudoszFQClZShTyMmR8mDyfvU996OlsPExiAGJ0IsdCX7xxZ2OqnUH/X94uFqj0tyM
	 Gq4f89qYMxPJxNkWLCKbXYrWhg6N1bLLW0/YhtA2aFq4rkIaPwxb9o+U9PwtE2MFSco9g
	 OEspvLvadb3zGA6m0HW63YYH73i4NjwxO0dteZ5yqZBEwDLHBHeP50pp5VrVOjbM413+t
	 ha+WPUX/DhGxmgCoKzb0WCQ5NF0l4DUkB/NlLmG3uESTDyBwwzLb+7gE0PuW7gq4bWPxo
	 NQwaxTlIB+GMOZn7kcNYKiBzSZxFHUzATXowcHKgRvwwKwLMmt3zH33FwnuV3+ckggg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZM18h01V;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E729B606A31A
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 22:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E729B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZM18h01V
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc36c77d2cso3805005e9.2
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 14:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797115807; x=1797720607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8K1AZRn1BWfQZ3XWDozj35m9EJ7HR3kwFhRU6A+I0sg=;
        b=ZM18h01VAIGudFMlqPr8UFTsmPyaYqQqg3GDCqaslhh2ZoNavXyNCxMe0JC4Jb62BD
         X7n5TKd/elZNt5h1slLXWgO5Zxos5HqLRuGVqB7IqLV2s/5NU4eCfxadJYbXcXDcnA8T
         Z8g69utXuP5LlRn0M9ooqlWzCQVnrl0oTYuRd9FetAM1bzvsa7V/jvvbql+MWtAsmHTL
         laPISNQWXy8U2B8g3eoT0JHpLZvydp3xksgf7ejC+di1wO9ex22ZT0eoWwmbiXQLKmBj
         lraQ140PKkwWHeFSn1Ove0YSVxNDzJeihf3WdfJgCuT4upkLJRcyrX/f31jFl4mhB+B2
         VWJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797115807; x=1797720607;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8K1AZRn1BWfQZ3XWDozj35m9EJ7HR3kwFhRU6A+I0sg=;
        b=tNxoBhsNr9zRMqWGWBxa+d43k1+myDUYcdeO8AGT4m9sKy6YnWerIk27/F/2Gg7G/w
         EUNQZZra+Ff3S2B3INeeJ8YUKKKLoJnPQ6/lKLNyueRdKfc4GwmzvD8eAYH8eF76AA1j
         vpeJrX3cS1wykGU6ZNTACj4y+fYxeKPBdOcqiTsZ8ksE66a2fgAeNfwG+2gX2Yt+QPls
         8z+8ohJ/v/sWyEt17alLiaHTOrI5Dw1YK30CN8cVxyDE45BybeJ4VdIM60itPPoqF3D3
         uUmnfs0c+OTC3SC5OvGOr72ulgyw2QhBjO4+ZhVMWzbrsJX4h0tcpWC3dW0IQMy2oR1J
         sizA==
X-Forwarded-Encrypted: i=1; AL+hErHsriUMVEn/wF57VOKKo5PkDZhkA9wfxh8GoW7KutAyWhE3z/Dx/jlIjnP3vkypx0tkEZ0Y4tqvzmNB@vger.kernel.org
X-Gm-Message-State: APuU4Z/otjkRM56LTYeXmR2dj7+inwU2EDXDAsrfCqWJhXORMDRjhju/
	h27B6Z21ksnkylxR45eAi+juzQa926KhFoWnvg3jmg2Q2wyZUMJVY7K5
X-Gm-Gg: AZFdTZcTq1iyrc6JsjGbWTyQhEdH8GHGQQutStp2ba5psJkJMpmzr4dlZfnsYbvfF0f
	C2dYucHRDNEHFGV/cT9bLEgX4M9Ku3wGtm8UWNXtOZQjCqihPVWFr6/lZaANshfpFU2Qazw6cQ1
	pc9wSKn4upr2r94q9xchLqE4lwbiAy2xTYbGTFjAEY2sbegzPVETM7PCVsjPTCNbuXCevMXytxU
	9FD83YHRogeo5XjPG8Kujvl/20VXalvFUzN8iG0ljv8rrKDyIH6zTHeZ/KQhVCmpXuSoFFFJKWp
	lkkq1MZsg2neIG+S1Z6II52j1pfMxM90ePxG93d3Jzn565p0VUCEDZHRyAt40K6twooYOKT8H0D
	tWlmN7UMHeFQPPzX/j/XZLRvogtYUJqTOhtPp7+fnBd7tJku2B7ivVH/uwnsIKpHWqUUt/0y+zo
	We5LO1nHUMQBVIautbA99TF4xvK1dfBwY61N4v4KfqaAJynHv3sjiPoVbCAeQOODnVNx04kWZMO
	Wwr8/sXvLAkj8Led8vx2XyIa54hTVkiaeXERELnItQYyDqKspWX9Uc7z1T+hp/opKmXj5Nl/cI/
	dO8uvf7RcHwjGX3N+iTc8brKY/zNiqBTs2Lbx35oOrF3Pfs5BjRseP4=
X-Received: by 2002:a05:600c:1988:b0:4bb:f74e:eafc with SMTP id 5b1f17b1804b1-4bc34d74314mr51475085e9.31.1797115807076;
        Sat, 12 Dec 2026 14:50:07 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c092:400::5:7cd8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm164040165e9.15.2026.12.12.14.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 14:50:06 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: javierm@redhat.com,
	devarsht@ti.com,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] drm/solomon: Add SSD2677 e-paper driver
Date: Sat, 12 Dec 2026 22:48:12 +0000
Message-ID: <20261212224815.548589-1-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series adds a DRM driver for the Solomon SSD2677 e-paper controller,
with the Good Display GDEH0576T81 panel (920x680) of the Veidoo E7
e-book reader.

The panel is driven in black and white. Updates only send the damaged
area and use the fast differential waveform, and enabling the CRTC does
a full 4-grey update. The waveforms are stored in the controller.

Patch 1 is the same as patch 1 of the SSD16xx e-paper series from TI
(v3), which also adds the Good Display vendor prefix and is not merged
yet. Whichever lands first, the other can drop it.

Tested on the Veidoo E7 (RK3126). Its device tree will be sent
separately.

Pablo Mazzini (3):
  dt-bindings: vendor-prefixes: Add Dalian Good Display Co., Ltd.
  dt-bindings: display: Add Solomon SSD2677
  drm/solomon: Add SSD2677 e-paper driver

 .../bindings/display/solomon,ssd2677.yaml     |  73 +++
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   7 +
 drivers/gpu/drm/solomon/Kconfig               |  14 +
 drivers/gpu/drm/solomon/Makefile              |   1 +
 drivers/gpu/drm/solomon/ssd2677.c             | 593 ++++++++++++++++++
 6 files changed, 690 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/display/solomon,ssd2677.yaml
 create mode 100644 drivers/gpu/drm/solomon/ssd2677.c


base-commit: a2ed11ba63f14b369c5d52b524e83a796338218f
-- 
2.53.1

