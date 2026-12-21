Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875402;
	b=b3S1x8+jeI6RrrqM/MST/diDDeBHyxr977uIXyHWt9MWzwzF6FqnVwqX7XXr8OKcaUdQ
	 Dr/FhCkS7uONzU4BXJh5QS8yffcVqwl8rh9LoTVXMr21lDv4Ig/ARweSNgwqK/E+oKFWF
	 9owcw5DwYvEIu9MIgx5eWJlOmKMd7BcQEVXcQzjid1TeqqS/f23onBHvPck6vgER0AcWY
	 KcekAqNBDOfC071Cz49EiHVRtYDNgls0nw2O5eALcunMnpiizC/hi3q/L2HOOLymf+NJ8
	 i4w5JgWhas+Ert4Hvm1/gOI9iR9q9uMLAN3w/O1Z0rRB8tpZszEJbbcHETWtnmMKp7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875402;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nu3VvqWouPow698hFmdoyXlhE/cbTwXF9kJ8gNJk8p8=;
	b=R/jr7rsB2DpGZMiu7KYx6UV6PCA/7AaqiQM2XjS/bgQ8EFV5Za2S0o6C6k6HU+j97HfT
	 RLRjqok6gyYU0/DPqOImoXcgg2a29Er54/C0q28EfG//QSMc3vKPN7ef0n/ADUNA8wS53
	 Lb5rPLnZYkkFdmcSkU0Kv9aTVBXr7J8bM4W0XeYjMVhd5E68ig5Ue23Ye5cP9S1iaGX5W
	 /Z024k5uE0hzcfDZgwoI7UiejoxrNaILWGi9AFp5mZhMVsTe4U1ut92ngRu63QTb/LfR6
	 s8r4tzB5DsCdq6dr5QpLt8G6GkZGTeAzWQRIG7n1xdbXzWBqHqj0u91WQzgW9QQR/gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49146608EBD8
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 17:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49146608EBD8
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so82925e9.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:50:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875400; x=1798480200;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nu3VvqWouPow698hFmdoyXlhE/cbTwXF9kJ8gNJk8p8=;
        b=ZJTTobXJJzN5CxmNDMlQ7Hk1DG2mKUzAmHP6ZV/LxZzinZq5yLd71pvZCHUDfhPFw5
         y0dMEzto6Ex/2zTBKiBY4lwo2TDyV6ppX8LNEowhvpWPcbLqhA4o4puavRQKf7fMc0gY
         nwjtNfKtb8SvsECUkbzzfKufSUo6KmtIpDCoZxEznwoGvS8tU1nOYfIxSM6UXNP1e6AN
         ekXde3u247pF5xeO2t+Spqhcp/wOuE6Bwt7fdaGAnMiIeOxkYiYbBTU5azR2gKKPcwkT
         nFehsELA6mbQVQuZoIIzXFlgEEUhBOqilXp3Jml5pzOBW28aysjJrBalSGr9bQQEUI+0
         u0Og==
X-Forwarded-Encrypted: i=1; AL+hErEELkeZmGzicvdXG8qhUNYTnlqm4Q9qvOjWfU3os+n0h8BvquUie5+87+hTEl4xdm/jV3r/xdJ1oBfw@vger.kernel.org
X-Gm-Message-State: AB4q+uE/TcZOhT0AmwY4RFI7LA+c8gTM3oTLDzgSiUzEYn1VC3jfGCCZ
	BT4dC1i7fR0B1Viu3+d9qcG6mowDELNjLVXxJHuivIMW7muQuA1db64J
X-Gm-Gg: AZFdTZeEpAhPFikvD9cqKac5C/ltrRm1XJyd7+ugXT3wHdjnrfoxeavboC1wnpd165B
	/5QPxasCBelCLcBy1ZfM+m6ch3iMlJXcXzW73zLkppnQ2C4XnG0Vs1ZqFzbVfrQO7OoPOKgIkpt
	E6OlViFFei1dNuMY4ZfC/1nDAIzG1HIuftQ2k8hlm+pPRjBAkkEAuML/a9kMCnvqvRUV9MRZp90
	ZmZTZvxJ4LzyLdUJ56uaJg3ZvyG+6un9FLurrZzKaZ+tycTHn93Uw5gJn72O+CqM0wdh6I5z3lB
	vWIEfvUdiY1Pyl0xKNpVH4ZwI36ZjSBa7hAqS821KrEH5Zy6G0Bt5HPUoExELlP3AhAO69dUKIS
	6Ta08YSy3O1UytZdaDASldrqwYkL2kqsNiMcYrSVavsnfHN9rnI4NTeQftRZQ8c9j9Js//b+BjY
	0FbxKUe05jy61O2iXy5207ueEqlJ+8oofmRZxIEIGxU2RNoA+LOj9haK20u2HiMJbLGMlLrxCQm
	1qHrQU5bXIrCWsI49+C3qoSjfXqStnT0EVyzlpRNcRkcii4HnpXGimu/q1pr95HJYZyugWfsMz3
	9nRn792DdVfpV+hSvBEnAORNsPNA2GSLxaSU3syKwhikHbx+FvVwo0++ilObsyYVFcVQs80/6+N
	aFdUHxPFNpvX1lh4mf0PNUwxKvYjqZhpFyNW1beaKXwicqoeQKSdcLnPL1xZPndygEB0=
X-Received: by 2002:a05:600c:a09:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bdb2552adamr139396045e9.13.1797875400574;
        Mon, 21 Dec 2026 09:50:00 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.49.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:49:59 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	Chuan Liu <chuan.liu@amlogic.com>
Subject: [PATCH v2 0/3] arm64: dts: amlogic: t7: add the Mali GPU
Date: Mon, 21 Dec 2026 17:49:55 +0000
Message-ID: <20261221174958.478862-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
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

The Amlogic T7 has a Mali-G52 GPU, like the G12A. Panfrost runs it
with the G12A power-up sequence, so the T7 compatible falls back to
the G12A one, and no driver change is needed.

Tested on a Khadas VIM4 on next-20261215, with the T7 display RFC [1]
and the PWM clock fix [2], as the GPU supply is a PWM regulator.
Panfrost probes, and devfreq gets the same clock parents and rates as
in v1.

Changes in v2:
- 1/3: add the Acked-by from Conor.
- 2/3: use rounded OPP frequencies, as the cpufreq tables do (Chuan
  Liu).
- Link to v1: https://lore.kernel.org/all/20261215103611.49320-1-tanure@linux.com/

[1] https://lore.kernel.org/all/20261213100421.907799-1-tanure@linux.com/
[2] https://lore.kernel.org/all/20261202115324.269132-1-tanure@linux.com/

Lucas Tanure (3):
  dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
  arm64: dts: amlogic: t7: add the Mali GPU
  arm64: dts: amlogic: t7: khadas-vim4: enable the GPU

 .../bindings/gpu/arm,mali-bifrost.yaml        |  4 ++
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts |  5 ++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   | 64 +++++++++++++++++++
 3 files changed, 73 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1

