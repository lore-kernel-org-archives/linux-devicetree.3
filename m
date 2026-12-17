Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475670;
	b=Mw+TdSJwuoxJ+ycnwPkbocpn/PaEtT4XbUePHJTe/HhlIF4f+fEcTgjrflntGeuUY2M+
	 2aIntWYVPsC4rHF2jh7qWbeWnMX/Ysn9gC8rIA2ZhFIN7zcJCz3oXHpNx/ywG2zOH5ryG
	 Y9T7snOb4cutHKCnW7rzdCCTt9uXRuZVtkD5cicF4yqq4XZ7H7vCnJ46QVYS45e7zi6sd
	 0UHtc5RcSdeHB/gaRVGuaeXWR0rPSspdyOJrCYfSWa/r8mALOeqWlyg7QIl9pbSqzar6c
	 4gnZrQWjx78wvO2nE6jVfyNK4Jm2SP10rFfdwK/VhHT2pnKX5HeJ5BTjHDp69rEa3Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V1sq+ttonTqxfmgflba49JElYOpu/h32TxeaOLm/Af0=;
	b=unwdkEWt7aUMVn+UiY4A39ZTNvcY+H7lujRqh04KFexHRKLbuB6JYj/BYHsJ4FLI12+q
	 YtWCdOKjLQ0Rclk3V1AGPE4yc41jYbsXM/WuL8vAWFPHOw3T0hEOrQUjq2PJ78BDbjXza
	 QH1RDOIx7h/opKEQC6S/1IpsnY2fqXTfGwygpqh89Pd8mHty2eaa9Cc2PK2NQRHpz6E7+
	 rELZCMIuMfTw6pjBuike3hJlParPq/t+yjgB8SMoFYSzx9sB4HMuYKSxZxVwh5xO5xOhj
	 39rmsh7/OhuB6Sxw6u/5pI/c4ElRO65l6KrToJAkxi37q6NlWQlSa/f8h3zFUttXtmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcWsfHUD;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADC55606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:47:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADC55606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcWsfHUD
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b546061d58so655203c88.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 18:47:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475669; x=1798080469; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V1sq+ttonTqxfmgflba49JElYOpu/h32TxeaOLm/Af0=;
        b=FcWsfHUDGaO5Smn3IxUjym8SrblfqC3QoLopTOAzcurUDdgU/FWYp+Yn9NoUB/3V+G
         KlmSSfYx9L6NKNKSuiqo4zuXHo2zFOvJtKzlV6cpPIfFVRc4EMITwAzgr/L28ds+DN8v
         YccNBxxQuZFIcp0FVbzz5ISr8OwprrIQIo9nIQW/9WQ7TrLQVU1QyqGC5fSripJzn2XT
         g6AMGkP/ej6t7El2MurWB+gDbyT0WgbQoXHBgwJfKPfe0BlZwfoi7rROjfys6pi7xHSu
         kcsm+flWF4x1azyvAUE+Ls4qOyLh4GBnbmoNKs2BLa11Que/qMa4RoMZqSwkDqa4hWjv
         /D1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475669; x=1798080469;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=V1sq+ttonTqxfmgflba49JElYOpu/h32TxeaOLm/Af0=;
        b=DtFZ7mEqfvzSBtZ5VXKKAIaGE/DRMcZCFQR0Zg6N/uTFmih5SmDJNwcUSadN0I5xdT
         4/2NRB4wZq6EQ8fuRgzKpfAUXqHK4IZD0gm01+eq0NWlhfDtO9NwPTUlSoSdmQdEZbkm
         qGlUJo89xzJtOSVp0xbfOAk/pnWJPs8Ra73/pfxuUIOwNFQTDFi0xqXyePArfU1xvA0R
         KzKJ9c2N3Q+zKm0effo2W/TOz7WDu2WJUvjVUk7zG/arv489dHMh02qGqDwB5t0IOAP+
         3MZ/aRHnXdkjsKUlr39qcDK3AquxSXbOvS9j3dVlnLRGMockLhFy27Ic2+LNrl9gNmcL
         btiA==
X-Forwarded-Encrypted: i=1; AL+hErH0uA1ExiAf8XKBitZQ08CkazXePNqaEPE7e2EWSD1p7mjS5M50QMS32BLjdV3YNJOUizWL8mprKUOl@vger.kernel.org
X-Gm-Message-State: AB4q+uGe1bsMUOM3/Yqlb8Bph0DyuI5PzgSVTdjNQzF07Y+CaVHGVRzW
	IiG4C8jdDcVBl1pvZds5bU+GnrIhgsP0/8/ZbceP7BnBuh+TSunlNVZh
X-Gm-Gg: AZFdTZdtW/J6oops2JTEsdFZVrqcPs1TriBsC9da5akVsyBoXvtCEqYZsQj4whJB6Sv
	W/Vnx1u9G24ad8dOXyhdII7+KTAfxK71IZdaUOMfEzwWi/wDPTZNDfKCKlIGxSJQgJuEuwLc0ob
	A7V9hCoPo7rUOb/cInYVER5GRr4ZqJA1MVBrNO/INteSjmRpRv8zPmkgHkvAWz8bcQeST0voMU6
	CIULgSrQirtbYlIWr+/uomFbQ0ipHgMssKQExHoNx+TMerX41009KFLOsfm8azusOs3ucf+Sz05
	6wktV//m35TZKY4ABig93jnDIh+xdEsC3zYQ9D81nWS2SWaqbzEmFX1zMUjNUul8/ItcbollsCy
	sbCtnq5usVYKVibaVw71SZvGY1LEoVanKDsS+N3CMXmfnCAoGg4tnA5b/PwUsmEAR1lO2ywInJH
	mgqIimwhxF614nXQ3qyEjbRGvlQ1ROaoTCFF98ve+5z/UpaR5xIDbTgPQnnoZaPAHaZkBreTYiP
	lSWCjAglhfGlmq2Be8YiU70kEJfZzLQzp/A6TujQzKE+MEUj4BCIe5oJ60GHmt/tlteF87rVZfg
	fo99x1N5w6RYXCnqZWOSZTXDnU9+dNs/EmOUH8co4QMeiIVDZSSWNjd7mUneSM+bUcC9oR54jkS
	X9vkNTRogN/388su4gSQ4DoY4l12WQFSwkVwPbjjRmg==
X-Received: by 2002:a05:701a:698c:10b0:1b7:7637:2500 with SMTP id a92af1059eb24-1bc0acc38a1mr361487c88.13.1797475668649;
        Wed, 16 Dec 2026 18:47:48 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm14812212c88.2.2026.12.16.18.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:47:48 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Midgy BALON <midgy971@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>
Subject: Re: [PATCH v8 09/13] accel: rocket: Keep the IOMMU domain attached across jobs
Date: Thu, 17 Dec 2026 02:47:35 +0000
Message-ID: <20261217024736.2227605-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217001735.3242899-10-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com> <20261217001735.3242899-1-midgy971@gmail.com> <20261217001735.3242899-10-midgy971@gmail.com>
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

On Thu, Dec 17, 2026 at 01:17:31AM +0100, Midgy BALON wrote:
> Re-attaching the IOMMU domain on every job toggles the rk_iommu
> stall/reset handshake on an idle NPU MMU, which is slow and noisy, so
> attach the job's domain only when it differs from the one already
> attached, and keep it attached across jobs.

I tried the driver part (05-12) on RK3588, a YourLand CodeBook:
rocket.ko built from v7.4-rc6's drivers/accel/rocket, with and without
05-12 (they apply cleanly there), as modules for my CodeBook kernel
(rc6 plus board patches; drivers/iommu as in rc6), swapped between
runs. No DVFS, so the NPU at its default clock. Teflon, per-round
medians of two alternating rounds:

                                    rc6            rc6 + 05-12
  MobileNet v1, Mesa 26.3.2         13.53/13.56    12.79/12.69 ms
    (29 jobs, 200 runs)
  MobileNet v1, Mesa MR !47275       9.79/9.80      9.78/9.76 ms
    (1 job, 200 runs)
  SSDLite MobileDet, Mesa 26.3.2    40.8/40.3      37.1/37.6 ms
    (30 runs)

Same results with both (top-1 and detection count). 20 open/close
cycles clean, no new kernel messages, and my out-of-tree
rknpu2_matmul_open tests pass.

An ftrace of MobileNet with Mesa 26.3.2: the submit-to-done time not
spent on the NPU, IRQ threads or job hand-offs goes from 0.82 ms per
inference to 0.09 ms, about 25 us per job, which fits the attach this
patch skips. With MR !47275 (one job per inference) there's nothing
left to save.

Tag on 09 only, the patch I measured; 05-08 and 12 ran with it as
prerequisites, on their normal paths. Not covered: the timeout/reset
path of 08 (no job timed out), the error return of 12 (no job failed),
and the RK3568 parts. I haven't checked sashiko's points on this patch,
including the Critical one about the continue in scoped_guard; nothing
in these runs showed a fault, but I can't say whether they reached that
path.

This mail was drafted with Claude Code from my logs and checked by me;
the numbers are from my board.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588

Thanks,
Weihong
