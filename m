Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258847;
	b=IF8opW4TY3beUKcD6k3V09FoPWrZzblLZFdY02Kt5Vxf7xJi+h8X+GKsIijgS5gs+VMb
	 qln52ZtcrReXlaHu4FDQ9mxt23uq/a3OXyuUYyF+Qjb2GMsIvZyz7gZngCJ6cyB/waH/G
	 gqtY3ycF0HrB/tjBnpahrXUNVtCvdaOs3MNoK0I4Gc4efMccs2OAyxyEfNTHQL4MrZV9E
	 ak9ib+QV9AU3Np6f+Jx1GD8/0z5mjhYuuRKbaPG6Q8Sz85emNkruqLRqfFpBlJL0h0Rgi
	 7RAH3H5cUog++2CEru+wkzaq33V8XE9jw+NQhP0urF7dqdwxLy+HdsS0OeG0x5i3JDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ul/Xo2BmkRLiWZlmLv1RlC0QmQwnvmyq6gZosn5RGmA=;
	b=kKAkq0Y4UNbNadKnHB3JvxqpmuJ0Wu6fIJF/15S9ByvpKoyJFBqx3FJ0wC/B6w8VlAu4
	 PlgWNxTvx7SszrIARQho6JLR+3mWvapzR+4pxt3tkkNFDB1Gjjv9H664S6Pgg25jgyikW
	 0hKhxW0R8SdWFpxBq9NduXGMm5O+9ib7DCbsZLH0bpvpL5Jp1DPuxxynljH5gMT0quvy0
	 VxwYcjdvxjW97AhwKrLobARLE1s/qK/sR7xbOYgg1YJB6DvF2Gd8+DbNvtWwCmPt4w2dB
	 iG24dYQ7UfO/fAAQ0hfEHMJBfKSEQUGAa+1N+KGUXGzyzspFLdYmh4rs63BAutuT6pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UxUhwoQV;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6510606A32E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 14:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6510606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UxUhwoQV
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3ae7d1ce1bfso36234291fa.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 06:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258845; x=1797863645; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ul/Xo2BmkRLiWZlmLv1RlC0QmQwnvmyq6gZosn5RGmA=;
        b=UxUhwoQV/QctIIIm5guxE0gTVBxO8OQL4LFKx6UfcjOvJn2l9kcvVrxKn8Di64a075
         qn0tyB/cGbmL/qgbdMn6Iul/Q99hdEcs41zQdlB1fShNbVTSfmRShshlJetdTGdtHU1f
         J3hnxaQUwYCMbCQ851Chasv7sCtqgQpuIE36bErieVCLVKJWDErTkZM6HOFvWsSg7y07
         VFUNrIkE+3DwOB2uCoqpRtJSV5aGHqoeqAgSftVZxxnuamO93CQSwsX/cunSoeZ/Rfxq
         7rSqdyN1DeZkpWFVF/4R7g5RrRwreKNcG+hN5uFjbWYSu4OoZFfyqZIrjM/O8tLQmCua
         wbpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258845; x=1797863645;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ul/Xo2BmkRLiWZlmLv1RlC0QmQwnvmyq6gZosn5RGmA=;
        b=LhkIsNeRP3bV0Qnr5pT+cQE+EfjlgWyQsvfWMCZWCqrW98SjK2VW36yq8/STMQDH0F
         OdV76LjXFINHjTEUIRbbSrKOpp+/D0cy7hRzhaGD3Od42LKOF91k8vvgWAotgosDv6f7
         xpiMn1fR+uFn7wHlUGUk1AEbfS2APlaNPLGjqem5JE+hrJoudSQRifpI12jiHGUBLHKe
         HLNCYY4Q6C8LqRtuSN5zY7CvL4Q8QRzAKM0GufL8YkTQ+LdBKJNGM8tKY8yAKHSDzkZD
         mAiisTrh5rNUrbGGNX3SKz02XMv7LHMIcpxsO3OKw8IscKKq9xOiXG+ozKuBF5G8VKnC
         svcA==
X-Forwarded-Encrypted: i=1; AL+hErEdxLC6wvoF+arU69Y9+f1TUMT+ih6CaroQbk4D3knXl6i6kTKRHwFSzpu7puYmo7Bayl9/pvTuSD5d@vger.kernel.org
X-Gm-Message-State: AB4q+uH4VgpaAEcNU5I/eYRz74mhYbZI0Nilb+EBOYkD/sBP9sfg3g+/
	X6SafBoJjBpyhsvB7ltE6Fl9A+UV2FMh+HUwJawmVc+YpIzu6O4k6YFO
X-Gm-Gg: AZFdTZfV7TzhYc6WV1muVygqckqLu6Iy2YtAbHc4wuzSF5WYCfoshyqtF1xLDnuYCiQ
	r6utVtYnjfqxqrFYk9fpnmIWNTUsGdiYT1iBPplx10EIYQhwOawBugp+ce+bE2bY0PVnXUZcbDp
	t+8oXhT7uJTBv1si9ygxsEEKXZA7Vz4WCLN3XmX2I4hr2JFe+vm+9bvzd8wZEL9El1l0kS/2nd6
	S3vktFcEtWp7/S91DO5BN4/KxmQFO4zuq6pSznE0v6dnZbgtjuhfx3BAG2GK5Z3W/RBV4zrF0HH
	ziH9kGVcBZsTXuaM94AjMy+c34ehMVSwbXLj15oqMLUjBE9IoHVSIeSrTsBeUqzYgiH7Q2N0ikG
	5TqhFa8aH/WDaHrip1RbDKnUOfNuLbQPMxtChTlN9fVZMb9TPwr5Xt6pNjMz2B40pAL6hD+7mGR
	GTM+Wuoprx0knPRDa6NhPwkmmd8lJTOitLQX+J8fZHMKUb/iBNjsuFNz0O5XVO1j2xH23Z/1ANA
	E2yf3R6xLq5xipQKOYCRb6ISG4tOFN+kt1KvN2alQhRmaQEdQET/Tw4eiYv7XZ+aP9uOmgSmWWR
	6fja/awqSESjAx+tB29flQPIePa2bwbz3dVPhR9KAEAvK3MeL9qE0HwNjiznuQQdoWZxYDxrGRK
	L10JySHP68yI99nTdw/wd+We4oIfbfY7mXfI3gv22D16dL2AJjM6l8wJ8rF79j5gXdbaRNz/W53
	xL3u9be2TDW3Pf89wEJPUJmr3tk2VT55Lg/M3ZcmG7stOSZKajtO1lYDN0B8EhfyemyWEULs+Y8
	w==
X-Received: by 2002:a05:6512:1391:b0:5c3:5fb0:8511 with SMTP id 2adb3069b0e04-5c51897d39emr1701366e87.60.1797258844801;
        Mon, 14 Dec 2026 06:34:04 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af89b67sm1464436e87.21.2026.12.14.06.34.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:34:04 -0800 (PST)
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
Cc: Sumit Semwal <sumits@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: [PATCH 0/2] drm/panel: novatek-nt36672a: Add Tianma TL062FVMC32-01
Date: Mon, 14 Dec 2026 16:33:49 +0200
Message-ID: <20261214143351.94173-1-gabin278@gmail.com>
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

[1] https://lore.kernel.org/all/20261214-nt36672a-prepare-prev-first-v1-1-4d9a19fa9608@minlexx.ru/

Andrey Derkach (2):
  dt-bindings: display: novatek,nt36672a: Add Tianma TL062FVMC32-01
  drm/panel: novatek-nt36672a: Add Tianma panel for Lenovo S5 Pro

 .../display/panel/novatek,nt36672a.yaml       |   1 +
 .../gpu/drm/panel/panel-novatek-nt36672a.c    | 152 ++++++++++++++++++
 2 files changed, 153 insertions(+)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.53.0

