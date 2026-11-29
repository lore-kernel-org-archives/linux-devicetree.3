Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795952258;
	b=Y+DxFHptfvtNTRk+alwVP2NSzaWs7v75ye9epc466A3XAM9VDYeCB/FMFRo7V874S5N3
	 l+9XZanqtEnpden32C0SY12eJk69pV70KnI2Ci6zrKDxX9nlLC2eDLZfKMX4DeDohcwcs
	 3kppZq43qPwORlJG8eqt1W4CqkGF0Ry5I+10MZ+Swd8NgbIJ0djqqWLlHnds9nECYEapy
	 YdKGMGeVoFopCa+M9dEngOlZneEIuKWgSvz412srs4Zv0seft9rmhe80tfnzr8Z3G2/k0
	 LI6GuhrpadVY1LtDOHjPdCDFOnNMPLN5SUKkzxYNNhXofRZ6DfFAWoKfbVb8zuq/r2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Qea1v0Vp8hLC0WNJOyR/kczlx5f60fRohRROOhdGfLg=;
	b=jeGh+JBEMFRSYg0TdUMf4PLK0k7tQk6Fa3XkTgC7hkheaDUnpNHxeqH2DoqtM1DuWs1W
	 Pjj9X6obNSjVF8gVciCXnNoJx/HteD08XRsQkG5C7pUugBRR+4rsqCmGRdEnl9ahLAsyY
	 orqcn+XIBjAj/Ia2Yxw7aiFCEdCvm5dT2rSCytl6dR1JimpyqnSZrq1z56bjAaKkh48q1
	 taIZzNZyJc2iFwp6yEAPg0L+pc2mznfjLg/6NW0P9Emgw4Oc11sEYcbgsObITUoEr9MDz
	 PlPdEUsQ7Id7iglvanzZJvMl6Ldxn0wSW7N8ZltxHhvujXQyzOd4YTUccwr6H4UgT5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e4DmuOC3;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1939860A263F
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 11:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1939860A263F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=e4DmuOC3
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so5611191f8f.3
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 03:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795952250; x=1796557050; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qea1v0Vp8hLC0WNJOyR/kczlx5f60fRohRROOhdGfLg=;
        b=e4DmuOC3pL23Kk9QE1PIQPoNvrxus3YrVwG6SM10Yedsfvw/e2tAUTyTY9OOZmsRDR
         Uv+XoP0qMRqU4adCgt2jOua2YDA4hyqKdiWPkQ2Q5sY7fypzNpoPB9476jr5V9bqsm4a
         6YNcnJaFdPXxKJ/cxCf2zPTm7oLUg++3Yuu5staz+Yv0XXO6v8zL66Jlm5CwB5YryEvS
         rQbOKEXxhHj9j1qJ45Jqi0Ws57jouwjDC+6ER/dIB0XrrHO1y7PXoxXDr5oQ3ynaOfoG
         igPZZ1P6xw/BDpvBxgaQdmcbSCbC6iEbgrjWGrwod2JmGCA+R+H1Bj+VohaqIZTNROXf
         ohVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795952250; x=1796557050;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qea1v0Vp8hLC0WNJOyR/kczlx5f60fRohRROOhdGfLg=;
        b=xHDwoeQ3/B8W/bp1un238EEwxbgiVuqcM8uhP3j97K5klLR2ZBMQB+YNcQq/t9kUxt
         G5iBxjxDAwNbtppOyGXsyF9ND+VOslTJ7sOb+JDJB5H5a1c21MUrTGYpz6/quWlLA4qF
         W5bnJJ6ZbiQfyJQlUyNzZGmqCQMa4Bw9YQusyGJX5V7e1uEdYAU8zFAeVxeeJWfFyj1I
         1ZLo9KF9EIg9eX2KlIV06WxhSxacNMAmXdoyHeEa/isbQxnurA7FMnrJ4LSZawnT1Iiw
         M3kMb+lCEy1dKkg63n8ZbaxO6730mtknsl+3vuf/87Vz+dTeQQJk1cKfXXwFjv0nrVnS
         lWVw==
X-Forwarded-Encrypted: i=1; AL+hErGhenRvDHBPFPPsPEb335l7Xw/3Cxdm7hGux1Wb77i9jZX9eishnJkTIKpx6NLugQOKZsVqQqoUVU8B@vger.kernel.org
X-Gm-Message-State: APuU4Z8SsfMp/4+pkX5GZEyx8ZwiufDrMSfK/Ba79s0IvT4nM5hbZHzV
	0imbHKDrbwz+B3Eo8qEiLFhRXdFcTiBmaeig3Ylcy9LUvWM3f3EJHjRyISJcZ3tVo1U=
X-Gm-Gg: AZFdTZdb8wRByBGw595AJCyO+w1eLBBSymnpPQ5mdtIX/8jnKL7pM5OpaSNJbOPVuhu
	3k4ZoyGmKH4giyk8WhTp6smUp+av2CaCoWnVprqVhB81E+1W2/KeQi2KwHdegQNLyMbwj9YO/gR
	3ilDfY1Y+TnJAwG649sc2OvTYchIoheKwl+6eMj62wqPwGG84tyEd+qRnfiuYrpcaKfOsNG5xRQ
	KATqgtfoSL3LsT0q+o+LPUK4p+yS4k8uouwjBKr854NqzBA6NYc/9+xuE0zhaIjPG2C6z1tzj4K
	Na2ZZZenQX/lWMJLdjIgYOqRCthwy0eyZp95wjxbNqjTltcHQRq6uCyWsYihatZww6dswBVYEbZ
	OT26R4odQ7M4yqxtNCenHolyo0IYi/QCPRtkaQZOb+RZeou5iJdkdXx+fMZyf1t1JT3d8ElsC2s
	koStHD0W/oKodG/EjAd5qah95yWiZ54WIKR/L9m2UiyG6hvDzy/6mITGGEo+b9JjowGvjJjeDhz
	krvocfLw+pcZmcwUr6qQ/dhwCRAZUbYR3owTM4Hf4NRb48xVA6HL53nyAl38o30mrI/3Qwd5HBO
	uvv3bBmlALyhnz4pZBxaZfAV0w2qS932W1NCwEx90kQRDZRcSVp4yzo1TCIcW/doYOFLXiwlBqB
	CMkaSchZ69mjk6pKw/HAUi3FIFUldzFW3fl1qCgR+Y1tZDswotLA6BHDCXSfsLBa2BLVOwcQ=
X-Received: by 2002:a05:6000:3113:b0:4c0:a100:dc7f with SMTP id ffacd0b85a97d-4c0a100dca2mr13519288f8f.43.1795952250386;
        Sun, 29 Nov 2026 03:37:30 -0800 (PST)
Received: from [192.168.1.22] (cst-prg-55-250.cust.vodafone.cz. [46.135.55.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm43301748f8f.19.2026.11.29.03.37.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 03:37:29 -0800 (PST)
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 12:35:45 +0100
Subject: [PATCH v4 12/14] Documentation: accel/thames: Add initial docs
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-thames-v4-12-003b1e3365bf@tomeuvizoso.net>
References: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
In-Reply-To: <20261129-thames-v4-0-003b1e3365bf@tomeuvizoso.net>
To: Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
 Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, 
 Andrei Aldea <a-aldea@ti.com>, Chirag Shilwant <c-shilwant@ti.com>, 
 Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Oded Gabbay <ogabbay@kernel.org>, 
 Jonathan Corbet <corbet@lwn.net>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Robert Nelson <robertcnelson@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>, 
 Markus Elfring <Markus.Elfring@web.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Suman Anna <s-anna@ti.com>, 
 Kees Cook <kees@kernel.org>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Philipp Stanner <phasta@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
X-Mailer: b4 0.15.2

With pointers to the other components, how users can make use of it, and
how to enlarge the CMA pool when a model's buffers exceed it.

Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>

---

v4:
- Describe the attach, the capability query's contents and the CMA pool.
- Call the firmware's word the sequence number, as the uAPI's Fence is
  the dma-fence.
---
 Documentation/accel/index.rst        |  1 +
 Documentation/accel/thames/index.rst | 54 ++++++++++++++++++++++++++++++++++++
 MAINTAINERS                          |  1 +
 3 files changed, 56 insertions(+)

diff --git a/Documentation/accel/index.rst b/Documentation/accel/index.rst
index cbc7d4c3876a..eb115413db07 100644
--- a/Documentation/accel/index.rst
+++ b/Documentation/accel/index.rst
@@ -11,3 +11,4 @@ Compute Accelerators
    amdxdna/index
    qaic/index
    rocket/index
+   thames/index
diff --git a/Documentation/accel/thames/index.rst b/Documentation/accel/thames/index.rst
new file mode 100644
index 000000000000..7d3c4727b5bc
--- /dev/null
+++ b/Documentation/accel/thames/index.rst
@@ -0,0 +1,54 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+
+============================================================
+ accel/thames Driver for the C7x DSPs from Texas Instruments
+============================================================
+
+The accel/thames driver supports the C7x DSP cores of the Texas Instruments
+J722S as compute accelerators, for workloads such as machine learning
+inference.
+
+Each core runs a firmware that remoteproc (Documentation/staging/remoteproc.rst)
+loads; the driver attaches to a core when remoteproc starts it, or at once if it
+is running, and resets a core through it after a fault or a timeout.  The
+firmware's source is at https://gitlab.freedesktop.org/tomeu/thames-firmware/.
+
+The driver and the firmware of a core share a block of memory reserved in the
+device tree.  It holds the core's Ring, the queue of submitted Jobs in the order
+the core runs them, and the sequence number the firmware writes as each Job
+completes.  The driver adds an entry to the Ring and rings a mailbox doorbell;
+the firmware rings one back when the sequence number moves.
+
+Each file that opens the device gets a Context: a page table the core switches
+to while it runs the Context's Jobs, so the buffers of one client are isolated
+from the others'.  A buffer is created without a mapping and bound into the
+Context at a DSP address the client chooses.
+
+A Job is created once from a program, its parameters and the transfers the
+core's DMA unit performs around it, and is checked then.  It can then be
+submitted any number of times, in arrays of Jobs that run in order and signal
+sync objects when they finish; the call waits on no sync object, the fences of
+the listed buffers order the work.  The drm-gpu-scheduler spreads the
+submissions over the cores.  A Job that faults leaves a fault record, which
+userspace reads with a query; the capability query returns the kernel driver's
+own limits and address ranges, and the hardware ID on which userspace keys the
+hardware's sizes and addresses.
+
+The buffers a Job's transfers read or write are created contiguous, from the
+kernel's default CMA pool.  A model's largest buffer can exceed the pool's
+default size (32 MiB in the arm64 defconfig); the driver then logs an error
+with the size asked for, and the pool is enlarged with the ``cma=`` kernel
+parameter or ``CONFIG_CMA_SIZE_MBYTES``
+(Documentation/admin-guide/kernel-parameters.txt).
+
+Everything else is done in userspace, as a Gallium driver (also called thames)
+that is part of the Mesa3D project: https://docs.mesa3d.org/teflon.html
+
+The interface is described in ``include/uapi/drm/thames_accel.h``.
+
+.. kernel-doc:: include/uapi/drm/thames_accel.h
+   :doc: Terms
+
+Hardware currently supported:
+
+* J722S
diff --git a/MAINTAINERS b/MAINTAINERS
index 065723fa307c..9ef30eaf381b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8224,6 +8224,7 @@ M:	Tomeu Vizoso <tomeu@tomeuvizoso.net>
 L:	dri-devel@lists.freedesktop.org
 S:	Supported
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
+F:	Documentation/accel/thames/
 F:	drivers/accel/thames/
 F:	include/uapi/drm/thames_accel.h
 

-- 
2.54.0

