Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896651;
	b=JHVBepVybC9IDVemtqKxU6N1nvaojXzS/9WmMGcaHsKmR3Iw6plDXaVytwTh7oOWsFgX
	 LStQ1+QCQod/4RqlmaND43IUgT1kQsGIntNI9XvvtOm+3S1GxcdoQnYfargVSNs9rv1hq
	 oqTgN+wXI6EQ+/ODlJcf/wNI2TbOEngvmYRbwo/PjaOoR2M1V0xMQyj18U2vduSzbnMlv
	 xHvWZ/ZuMiHPg8Z5byyaSpBTvSf345YIorrUfZZidq3TobwMqM55eB0fVyEKt0iXuk6YE
	 R1CS/dZU+LkklIU9q4f1+e8Vo96MbbKmQu/ACDqzrBK3lhd/2AFxnnM/E3LJoR7gnEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dOwRxwxkcj2+RDDNWZaNEC2dSWF/lmUHWFIJneVxIDk=;
	b=t1QFawTbhDYd6EmNun/A5W5ZpWDsDtHgd9vajZGeX2MnLWZEMmzCaBJTLld/DWhNJIyn
	 iaTnE0os84xBuGSHdkL3KyvqY/hpN24vy6q532shUyAwyOs96zrmBpBxFTMI1y/jcxevC
	 oDyq2OOmMnxrRY02fvHTXihx+ZetZIz3mBRuxeY3kNppF8yudiyc6Nb0VVe3tPjSU+q9j
	 PCU2dXwgcomyTkeLQrZdPjgd2r6FvS9Fn1zsPmOaqKa7f7JGGgonfhG5owjuoHfuvejyE
	 dLPriG2Y5dMIC+kL4w5GUTIKCuRak15I7llzDVOFCTFTiSYOvegzsog3H2dHeikwAyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+32lfcV;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941E5606A685
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 13:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 941E5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+32lfcV
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efce145bdbso5679916f8f.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 05:30:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896650; x=1799501450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dOwRxwxkcj2+RDDNWZaNEC2dSWF/lmUHWFIJneVxIDk=;
        b=X+32lfcVKCloGFmY08Wu99Sb1OaZXGlOm5bUi8hwufv+r3DeGIoL0n/rtpow+R1gs2
         iVHGvsZCLdEptwl6JSBHVAr+w61G+3jML7jqGSQPv0RhzV9WubXY50f5p8LDW6GZ04ro
         fwy+dEnts/PBIh9GqVmjCtfhfvtY44KUR9KG92JiDHJWcazhx4wbgDuQuab0zKJjChvu
         DRAxcHivN2NFx4PwQxcD5xVwe2ZPo80IZVeNsbycU1kcJnAtLKeegYukadjdveeaj4Nb
         UqLB2v8A8+d9DNcsosNNIhU/EGm/ldA5AqZ0EXwefbF9uzNV9xiZO2iezSuWNi8YQJDS
         Aq7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896650; x=1799501450;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dOwRxwxkcj2+RDDNWZaNEC2dSWF/lmUHWFIJneVxIDk=;
        b=FHoQUiNJISBEKyvuqnkU+nCppXG3Op8nOxG/w65N18TcdFY64FM/s/zo2F9Ul3NOtf
         p3s+/URoIMjVnXZw+fIWfFQiGz4Fi41zx/luO8iTBU/u2OylsjFHe1VxIst8pJdYehFB
         x3bBikfXJTGIcq2DePZjhBsqPbUO2398BaMEypk28QZa9hfE+5UHcN8XcHct7yUw5xMV
         Gn2gcJ1BXzJONFEvCBncZGV4TiNBUWFYtJHqfCymrfk63Ho28DMaOjnEeIrTC8iynRsY
         XqeIJQ1F31NyKdhUg81mrF/cyFdMA4SflcVsQKCPIKGCQWXyTtWwM4bEz1UiXLx89H2q
         C49g==
X-Forwarded-Encrypted: i=1; AL+hErFtFW4ofecT+k5n4n2Ni8kdvzmPA9b+HUiUXWIu8PApyxKYONgv/7jYYrNeoRXS0NVkmd4Wk3q01thj@vger.kernel.org
X-Gm-Message-State: AB4q+uFYuys82u/CkpFOA9LKLqEeIHhSOVRABVUxsRG/Aib+g1m9tNbQ
	NhibUywTrJb7OUPmHOSiTUt7CtO+jgJG7Pj5nCH0NaJS/F0PcJ27PyYG
X-Gm-Gg: AZFdTZdae9zcqu3pNytiUyoEc+40cXuHjswZ3Wf7VmqJuyM86OpnvwrpxJgWHwEOpYY
	N3diDK2sT/oN17t4JM7W20biULcX8viuqulZ+sfEMGgTqCw6DGj1FKJ1dePEWP9p7/dzXTfu8Ui
	L0fsUUwlQLmtA3L87rY1s7Vo8NYkZVuwCNNb05ICwTqe2mFvbQkYH/21Wxh59GjRx5THAXMtKxe
	Z+NeNl08QN67tB3t0s9h78RuV4Txj50mWQS/+RX5EpTeEBcfGOd/+vzJrTcS9UH0BRpoCmLWV8u
	1gcpc5RKepjURmf34obA5gu66+m3gjBjmBQdEc5Rdj2j3En8KL3g7oSG1m4vjLHEVbzL3MLAwZy
	j3i1ZhUat6JnmZbT4LlMvpy4N08x3YGqOMs4lFMRyleHpehnOnEx599r3ZILYkfL/fRaZ0/jewj
	cY5G9X1pq2coMOf6RsoLHxEypa0G+Ye0RnkGOz3cAc9MnO6jqxujZ9iiiEYpBHWYtazdHe4mgK/
	a5KsBtw+pN/UyXmx5pGh7w/GdSjDSKO9JAJtYK2pUiry4zxLzFmy9+KP684yVg/j3lFG7s+W1P1
	XaVd9/mNxL/ifOq0fv6yDIT/sb7xCNLP7GIiGaprztU2dzHSM5My6ioLWVFK+YPADQ==
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a99 with SMTP id 5b1f17b1804b1-4bf39370d84mr268754545e9.11.1798896649724;
        Sat, 02 Jan 2027 05:30:49 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm900657255e9.1.2027.01.02.05.30.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:30:49 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Junjie Cao <junjie.cao@linux.dev>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abel Vesa <abelvesa@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH v2 0/3] Add Xiaomi Pad 6 display panel support
Date: Sat,  2 Jan 2027 13:30:34 +0000
Message-ID: <20270102133037.6712-1-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Enable the Xiaomi Pad 6 (sm8250-xiaomi-pipa) display panel.

Patch 1 adds the xiaomi,pipa-nt36532 panel binding. Patch 2 adds support
for the Xiaomi Pad 6 panel to the existing Novatek NT36532 driver,
including its 120 Hz, 90 Hz and 60 Hz display modes. Patch 3 enables the
Pipa display nodes and describes the panel supplies, pinctrl and DSI
links.

Pipa uses the existing SM8250 dual-DSI path, with DSI1 clocked from the
DSI0 PHY PLLs via assigned-clock-parents.

Changes in v2:
- Fix the Pipa panel reset GPIO polarity and drop forced output levels
  from the panel pinctrl states.
- Use generic regulator node names for the panel fixed regulators.
- Program the 90 Hz panel registers during initialization and remove
  the panel enable callback, avoiding LPM DCS/PPS traffic while video
  mode is active.
- Determine the current refresh rate from the panel bridge encoder's
  CRTC state instead of storing a DRM connector pointer.
- Use raw register addresses for vendor-page writes in the Pipa init
  sequence.
- Set connector display_info before allocating modes.
- Make the CSOT mode table initializer a constant expression.

Based on earlier downstream Pipa display work by Luka Panio and Armandas
Kvietkus (rmux).

Illia Novikov (3):
  dt-bindings: display: panel: novatek,nt36532: Add Xiaomi Pad 6 panel
  drm/panel: novatek-nt36532: Add support for Xiaomi Pad 6 panel
  arm64: dts: qcom: sm8250-xiaomi-pipa: enable display

 .../display/panel/novatek,nt36532.yaml        |  16 +
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      | 120 +++++
 drivers/gpu/drm/panel/panel-novatek-nt36532.c | 459 ++++++++++++++++--
 3 files changed, 563 insertions(+), 32 deletions(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

