Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796634186;
	b=i9ZDoPFwZvhR3fLqRTKYG6aZwTI5WFO80+4A6RAcAhvQyHug1OAOxEV266zEzh+8XK82
	 RvyW7VYWA5B3vMLDNIc/7BBLjlh0brWx19OCl0p3LpmfeemfyHhRIKQcH/9TEcEZZwpFM
	 slqwGGz1smhuBQFki1Mm1Hij8iuDknk4+0Y5bYbB/x50QkMG1JOz/vRift95EvfBtcKSf
	 tRJK6cqbhw7UuaizxrZ12qQa5rosbJTZll5Qfe0mq4csFxU5n5I9fiUcWCUSn2wvKAUmN
	 lif/3oexbiDSPWVBiS40Cy3o1UmzYmblIFSn7H7KJ0GVwsbwG+x4bzISPVy3SQJypWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xptdYMeehcHi3V8fZrTWJy772+ykfY8TN/h0jVWlrfM=;
	b=3KT9o7fGnT77eGfH4ioxsegPwvtoxwo4n7tTIewM4jpgtS55RkC7+KsaXuUiitzSIODz
	 sRYxwOinArSYo3EC+h/Z9AGzgVD60WgzWXvcw4/pVeHg0tuwhNKwwnq5KZhyrvZKDYpI/
	 9PPN47Xx/HUEhyEyp3IWpqzDgEpaJ7Dgl/F3XBjLyookQdIojVAOtbIzqsLExkM5EWZBQ
	 HfoH2i7qIawUwp9hLluGze1oEBim2kx/6iDOY+qfn9xR8G/sxMlZuz9wt1i30Ik5s9Ukn
	 Po5KbxkJ7VvuaNI0Y1fMMh7tKfrrynz9lmLkfzoNTxXxm5ejW6nNlkiqw2i+P4I2nuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytesatwork.ch;
	spf=pass smtp.mailfrom=bytesatwork.ch;
	dkim=pass header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BWBB1hbu;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF08606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DF08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytesatwork.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytesatwork-ch.20260707.gappssmtp.com header.i=@bytesatwork-ch.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BWBB1hbu
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so1690397f8f.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytesatwork-ch.20260707.gappssmtp.com; s=20260707; t=1796634183; x=1797238983; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xptdYMeehcHi3V8fZrTWJy772+ykfY8TN/h0jVWlrfM=;
        b=BWBB1hbuT+rP1VZZjvH45xpBS1Frhev+aydBVQ8jAaZVT4DyzzW2EOssSoEuXjMXBS
         z3Cr+td5cxBn5Nsr/niqOP6wqVoExkxI5ZOJXJnc5kk96hwCtqmbu/JFyd5EETzWev1z
         K9tsmgPNPQIOe0xxU54oFs8thKIEFmxzKf/HIiLrfsJYNZe/Pk1d2a8eUszyh876dtys
         S9PDOlT9sXqOAiPIfRiwj16Yaqpi4jUfk6osQcb2d3xCm4LGYfmd6HaNZkZ9z2AllcfJ
         SptNXjl7IjNLjtCZ1PM/ltzR3iu9j2sDj4YWlBJHlFO7iXuryLhHSFF++NefNc6peBBq
         dMzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634183; x=1797238983;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xptdYMeehcHi3V8fZrTWJy772+ykfY8TN/h0jVWlrfM=;
        b=aDG4sLt9E3tvUhKnC+LV7TvMuLRT3X4JbM0TkR7q2TPq1wjwDEDCBXAui36MY0z2Kd
         KiokuW9IBpYjO6uvXOYpnNr5VU5Q24yYYigEInr6ou3qTMm/5gzvkXQwDl/0KVjydS7j
         n2SuqkVmmWZfq/w2rxvgkEg+ZYexDTGd/Vo3zVWqtQhEkpzKcHm/1e/1LeNOyYjmVKuF
         eULxdoogm6OYNXqYjFOugpfoOg4Rn6H9GHZExJhAX/fd1R3jrxgAMqNRz2APCCSTGXlN
         LN9YOd6EsB2Zi8cz0p/SmMLR5ZPFuCjZEeZ4OetR3J03R1hauZe3oHnv/DkNkWBGovue
         GnXA==
X-Forwarded-Encrypted: i=1; AL+hErHmewIT88ZN3EavPWVHvg3J9mOM3Vn/DfdeLvAMR3GTuMOry94CWI/jhnQ5ML4o/vOtfrxR7McLUeAs@vger.kernel.org
X-Gm-Message-State: AB4q+uGuCGTGVT07d/jFTWx77Isjq30aqNaqHWnnr2UljPiSUiIZjss/
	mUvHnf6zRR7qZdjiKnMPPUPFePHIRK7qHNnqGp6jyWRYnSaZnn9jMD0wXPR39RSDTa0=
X-Gm-Gg: AZFdTZfj7oK3skJHMRqnhIhwHz/pqgl+oU30IYkkdgVRwqdjKd4z0Mkm5o6WLS7dHOq
	yFpk80odpPCFSJtsJptjlzLp4GcxlztZsPUwzBD2L7+14er+iXEj69U3YUF2jqQea7h9d5uKmnY
	9g2w8lK8oLfkIJTBMwSFe3zmYEqBydrfXXqFjtA9R6RaZhVPa89+0LjjZEkbLdRINAC/DEDKto8
	Ri6QUa4bicfa32epyTyIWDk8WcYXyMMZtvA5+kJ/D3me7qexo2cCeRbci+eb4Ej6dAem4JvEI3V
	VB6pp75KGNgPq10vh67RVtr6CTSCe6hypKCQEnpnINZZPWTpHDICF8ftXu6hkLWP7iITC4dHZSD
	s7vVyr7mUCskP7Uv3vNKxhhGDXf+UEHyfiffq/oQy/9IPuxqjuqDBmSeAsV7XJj1/jsGX5x8ipl
	klLRrSFlgX07GjFvxGfKhZZhLj9J5z0tLQm/f0BUFgtasffLNGBQjMwpu9C2KBVposeZpVkbGnD
	tlZH0euwDboFFDHNB5amC0RrnT/Sg+9vEs6d/XBQQt0ZYR2hpSterdFXJtiYe9LDX2qzFjFf4bL
	Wk2XZcOhQLZjiyrIU28JepVz3R6bd5HXxhgrHmCZ4sE1kEzmRMo4YrL/BiU5n12IRrDDwicfzf6
	aiNCTzXY3tw==
X-Received: by 2002:a05:6000:45c1:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4d1e909aff5mr10802107f8f.28.1796634183267;
        Mon, 07 Dec 2026 01:03:03 -0800 (PST)
Received: from frobdeb.bytesatwork.ch (162.40.150.83.ftth.as8758.net. [83.150.40.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e06sm22654124f8f.24.2026.12.07.01.03.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:03:02 -0800 (PST)
From: Frank Obergfell <frank.obergfell@bytesatwork.ch>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	Frank Obergfell <frank.obergfell@bytesatwork.ch>
Subject: [PATCH 0/2] drm/panel: simple: Add Youritech ET050WV05 5" LVDS panel
Date: Mon,  7 Dec 2026 10:02:40 +0100
Message-ID: <20261207090242.410114-1-frank.obergfell@bytesatwork.ch>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series adds Device Tree binding and panel-simple driver support for
the Youritech ET050WV05 5" WVGA (800x480) LVDS TFT LCD panel, along with
the Shenzhen Youritech vendor prefix.

The panel has been tested on bytesatwork hardware.

Frank Obergfell (1):
  dt-bindings: display: panel: Add youritech ET050WV05 5" LVDS Panel

Stephan Dünner (1):
  drm/panel: simple: Add Youritech ET050WV05 panel

 .../bindings/display/panel/panel-simple.yaml  |  2 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |  2 ++
 drivers/gpu/drm/panel/panel-simple.c          | 30 +++++++++++++++++++
 3 files changed, 34 insertions(+)

-- 
2.47.3

