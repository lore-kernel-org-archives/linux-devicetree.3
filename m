Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376286;
	b=w3PYL575/ilYptLlVdYJq/DQVUO2hICkCjFlypZlIgcQJADWg1oKFDwBgbTb4MmeQ67i
	 RptUCJS+UFHRWupH7ykWJrIV2DiLwzqMpHi9pn5X3D1NSPPOgM1Ym0tnpTL5PqRqUEr8W
	 1iYATn0WBe2MFZQRxm2ywSEftPHD6x4cJ3u75njcOtZe0VyAgIovl3Gbh9LQC6XzAVyrn
	 EUgKVCoGtfguwxy6anoBTIigQYOJCQIIUMHM6WQ7wDVtO8r8kxMnfl5G2mV90vV7X6chv
	 5Ipbpy8m4K9A/BSHOuFsrTICLoADihchofxsDW4/EWnOzfLDkG7yrqktdBsLVStPjoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PL4m4Is6axcFyg4lnIywXFtP679EjUWtzmFkfX5YpaA=;
	b=2fciacsjIRN+vNR+smly1rh9XaWp9awGMczf983cPRiClF7BRzRjIk3T7ZOsUAh3JbK7
	 +Ek+rjL/T6RgYqSJUE7h8v/J8j4/tqAUJMrIcQ6SruWfSTeYrXtpa1FCVAG7TUcAaDHTt
	 dYP9SC1Pp8aNDJ672HaOp/jYZZD0kRXWMWSfiqbl38akW4/EIyp/zTSCh8L+yWloex+yd
	 6r40dUstPikMDHGQQhSrPS2Szdoa8TCoqG2ClqBLU6gtslYvp/SJES0PsZVb+w0PQ4WR4
	 aWg8bTndMqWuX+QXz/avDeXG4Smmcbq8jgEzHR3Pbg8OpL2Q/Bae1eujkzCmJo5NiBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHD0GPJH;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAD00606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAD00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fHD0GPJH
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b023d545d6so11977011fa.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797376284; x=1797981084; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PL4m4Is6axcFyg4lnIywXFtP679EjUWtzmFkfX5YpaA=;
        b=fHD0GPJHZMPbRu81MD7YlQXDAMsW/dNkNC4NK26bohNHtD35vHbR/Ppjxq7ZOKv4oV
         tIVO3ssUZ7PosyZhbB4HMFssICMlGu57ZbvGQCeAxQyyTbBNXmKq4haeQ0Sy03MEGGYC
         H/PE5v/VkJlvC+PvoR8LsoIs+SqsY1Igc6IEvSE1dZT3RaNlq2yPKR6aAsaeg6IWKYR4
         WZzxPI4+QU6QRzXvbkIGqATiyGD5NcgRPS5eljRedChC0LDha3M/Svm6k8n8Lsn/k7bb
         gFV2E6FZug95MzndvbEHVlCicsggB8DfX5mI0lMCg36LigPaoqU0mzXnKx3fv1ZrdqTg
         quyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376284; x=1797981084;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PL4m4Is6axcFyg4lnIywXFtP679EjUWtzmFkfX5YpaA=;
        b=xxRxgyh845+T/0T8KToMGc1g8cAVHaKMDQs9JD5bgkKTHX2MLiP71uOK96w8ew9ELm
         QnedUMLbjeIHKTxc71bJ5TGn70wWbh0PWykbvuxj+9EUiQH2maTSicM24wheG7rLmfU+
         EQ5az8FSX7BnmQbNQ5erYqusVpbVZq/lnnoCDkXQRvLfe5s4S69Ll6A99eCzoqnC37+R
         x2tRHWSTKvG2Rx3cgzH0h5yBhnhyZOGpXcTiEBG45ajeBxCpsqkrEBgB2VjJ0x5ix9OU
         mk7s4pP0bXzRTiigk9X8R/qA/Ahhwe5XwO0al3F66yEntboNC6Aqfeb5zyAv06pjXAsO
         hpcg==
X-Forwarded-Encrypted: i=1; AL+hErGki1s3OqQEFLMOIJ5JfOmwOol7Wh0CY5zLermae8htRwD4kbMkVH2Q0b6xCSHyiSBtGDL29/avhdV0@vger.kernel.org
X-Gm-Message-State: AB4q+uG9UkCsRjCjdzjIhNz9/9x4cBSZ4k5k5UO/dyTktZ43tWJreWID
	7YEUBd777REfH4LjoX5gt9pSpUxMjVRy2+WdEUKPx0InmXcHa/u01IkJ
X-Gm-Gg: AZFdTZdz4ZFNryfgKSQHSuCE7jA9NUSyfDvqSyVZ0pGM8jdMXCZtR5bgAfoZXKUrxsr
	DoLFxiQATISHFxFhQMLo2cdW6vVopVwL6fX+QlN4UsW/PyDnbLsamh0+spPxfi8n0/Iewvd+cyj
	YL50RB5ovpiJh+fafi9hCRjNcx5PWIjHlt+O84hhm9FqOyi4qXnUHOt8cvFUX3+Yz1zq8SygdfM
	m+KjQnZwsZoYzesw4dp/Dl4lfyPjC+pS5Fu08V4a9DjNrtPy0bS//bOUDjbLsNnzjJBwMGXq+LP
	d9o1NPeG7MQL5B79pAVHNqNhlpQyGugpBJAvci6Ym9J1yQ1ikgsajtLRjm5gDII7L2bH+z2llBu
	4Jqou9luOSyerS3UNTa/rB9twps8PQIrN6Ae6+fkJ0d5/8O6v/9C5r8aXkeX4gKcafoLU4KkGZz
	aBdEWPLYSSQelAMOzfpq3SFQMyQXEMIK9/jGMZC3w3O1gWKYhuxx26vbqPNnVCcX//hh28vcGDr
	MTsaQ4ipGDwQKi2wTb7zkKkDraxqZLdydcqFMLEVVdselmjK7gfmrJ1lUAqxn5mnhkizBKnF6i5
	uGpymFm9Kde/DmHOQd/176JzLxWOEJIZIRKJ7yj2ewGEGZV4Oj45A+UDt/mLgWEKuoFgDMBrW0c
	TnTQDfBZAe1Krn9+QOhAJHgpS0sqotViD0JFqCEQduVNKxqmazNFaaawdCWXFYHoTaBd+NTx/cX
	ipOgaATOUOUsC2JJs0PJToQTC0o7AtvRLvhfSInBVdmhZ0hJhy+Y3rO98U3ICUNmYbhTtqPxQJ6
	rI=
X-Received: by 2002:a05:651c:1991:b0:3b0:1b49:ae07 with SMTP id 38308e7fff4ca-3ba09845a38mr672761fa.28.1797376283566;
        Tue, 15 Dec 2026 15:11:23 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dee80fc3sm1746431fa.30.2026.12.15.15.11.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:11:23 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: David Heidelberg <david@ixit.cz>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH v2 0/2] drm/panel: novatek-nt36672a: Add Tianma TL062FVMC32-01
Date: Wed, 16 Dec 2026 01:10:16 +0200
Message-ID: <20261215231018.168707-1-gabin278@gmail.com>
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

Add the Tianma TL062FVMC32-01, the panel of the Lenovo S5 Pro (SDM636),
to the nt36672a driver. Init and power-off sequences and timings come
from the vendor device tree.

Tested on the phone with the driver from this base built as a module for
a 7.3 kernel: the picture is right, and screen off/on cycles work with
no DSI errors.

On msm the panel needs Alexey's prepare_prev_first patch [1], like the
other panels of this driver. The series builds without it.

Changes in v2:
- Patch 2: add page switch helpers like the ones in
  panel-novatek-nt36672e.c and name the pages used by the new sequence
  (David).
- Patch 2: add a comment that the vendor sequence turns the display on
  before exit sleep.
- The commands sent to the panel are the same as in v1 (I compared the
  command streams), so the test above still applies and I kept Alexey's
  Reviewed-by.
- Link to v1: https://lore.kernel.org/all/20261214143351.94173-1-gabin278@gmail.com/

[1] https://lore.kernel.org/all/20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru/

Andrey Derkach (2):
  dt-bindings: display: novatek,nt36672a: Add Tianma TL062FVMC32-01
  drm/panel: novatek-nt36672a: Add Tianma panel for Lenovo S5 Pro

 .../display/panel/novatek,nt36672a.yaml       |   1 +
 .../gpu/drm/panel/panel-novatek-nt36672a.c    | 171 ++++++++++++++++++
 2 files changed, 172 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.53.0

