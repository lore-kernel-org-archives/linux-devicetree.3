Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850869;
	b=zTrY+A4GrfNFtx8XwRh8PqZ4hWIIAQGEzg4vEPIods9VdIWPS/6n1AQjVTpZhX1Vhlph
	 ovNjm3pSa7fFAtNcX92LBIzWh+6m67GsQrFDefWAxvS60/8bkGyZ1g4uZpBgm2ya7N88D
	 bDAq+ZHKLKddh5esajiwcoCmHpSqa9NJmsSur0Tx9MBxT2onHryJxR4Zy65VvS5c7oEUk
	 zEdo5eg8CO5oyEbDr64xZ7EzLZzevTgdSmWvt5EmI4BYqnlfIfrOz00D4ygc549Ogc3/v
	 4goOzm57frKAfSg5sjkK0DMrffFrD8Cba3xelfMOTz4BkmySUgueZsoL8vJfMP04hMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/m3QB1l/FsFoMg/d8rfJ0MxOVP6meXYuIF7JgjMP8fE=;
	b=fufU/En69k6CGSmWK6uROfoFdH9EpfIlpGAyOTZPQ0oKhixSRh6Ezc8/TZCZRGQ5DlMV
	 KU8iyLcsw2d9rkPAONkratxvwTyQGgagzJemMiHKRoVLj3dr2l88yZqxwWSIlW1Ggj8DK
	 HamhBg1mdmYXyOCiRlKges4yoJ/TphnWMMQIzIhs8QdaCImOALKUfiaLCRPv4Mxwfs9Ys
	 jpFpeRscrGA58/+UuOVYsGWhhh7SAYR+63mfpQUwqJxM1fyLf1TWAb/OwZKNzP91wfnEd
	 o0uOUcFj9YruzqIKnr3DVzVuzV7mi24UtTl7v2NxXXlGaj8ZLY57Oq1Um6seOpOM1TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b="mlqx/M4h";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D8FE606A332
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 11:01:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D8FE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=mlqx/M4h
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5285803c88.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 03:01:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1797850868; x=1798455668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/m3QB1l/FsFoMg/d8rfJ0MxOVP6meXYuIF7JgjMP8fE=;
        b=mlqx/M4hfT3Aos4FaIt//hFiusov2TsryIvKAWQ6+EzPG3Lq9kLayqpwukk7BIUTF0
         HqGMc5U2eSARxA9++wrLcixMYCWHd0LTn3NNObka774y/zG6At6ulcqVaEj6KABjVEat
         7/ecPwwNkFlzWkNXjKkHxP0s2aSrocKLTLc+E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850868; x=1798455668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/m3QB1l/FsFoMg/d8rfJ0MxOVP6meXYuIF7JgjMP8fE=;
        b=MZb3mo4uSOCIWLzcm1DLUoYcZY9tcfVfxCqUQr5jJ4nAhKitsbI9pE0rQMnkj1YtrI
         3/g5rQ7cSmO0gonVZNw3t/5jl65hWRgAaBJ27AwYtvHa6bfzxc0cOVi+JH5m59OCBnes
         Tbnn20+4M/8aqitojIrfFVFQzp2KT5iylcQAjxwBOKMyEMnTZY/pOMSdjC3RwOl1LDCf
         CjWmFrPbyDHypl6pZWKdBjCRMeGf1ODg3cgz0c2/6CfLaAZTKqyFaqR/iGW7u3Ypr1Hq
         nJ78GXwgehak6+lrEn+0BUeYSZsoIxKgPjzhchsTEvoHeqKiSyJfJx76ay46HlEHueTb
         DsuA==
X-Forwarded-Encrypted: i=1; AL+hErG7m4PDAmUzrJAfQ5X5ee7h3/tGoFwC/HP/Cvp9B05G+AqlC9ZiFxfJDpI+zrr5eqKkfX39YabK/1yd@vger.kernel.org
X-Gm-Message-State: AB4q+uHx8xBOs2tjzIrmqThv6ljpn6jiFBrhiDfM96C6vL4/si1klS1V
	hZ0Rd5zbMRRdfWUQE3CQp/J5ckkB68NqYzMXK3N3gQ7w4H5gX5RcGMD1BYgkKY9PdSU=
X-Gm-Gg: AZFdTZdZR+7btt8M599SPVD5zRsfUWC+SpRdOIKJH8q18Go9aGhiDYm/sOYXImIExPV
	gn2sFLq8VxFB19igRZD5wSeH5yBDN/EF5rx6rejajzk5ZLIhb1+xt1diNg1PIAzlJ/88Tl7jw3L
	+7ru1iBG/spsmQpNs2XpPoNr9ys4gilpIMNb09zEGCFTqzZvOWfYQk1r4DCSqrqbnhnV1ro/6yg
	2b2fMow0I0s5T8G0+ogRCgy5ppY82GkbIZiRwbZOv1G1eEZckmRi5qCSvtRtyJK87HAqIKHi916
	W1yzRrZmKRhIx1UZATYpM5skkasQQ9WPq+TOLwEDEoCXuwIegVTxmJB9FwjBFgwoYkrYeyHHCWN
	3b0sU5ZRuZB5wcap6XcvYbEf/WpT7gLDRA90xXT2j/Zy0jUgiMBVlIX3JsE5m7+2ZRU5Oxd/CcW
	hr3ODvOfmRKZYPhqyvfhusk5YiFQ2lxx3eyqjmLKnXzntICwPfo4HvKRJJ9/6TwT7jbsFTUbU6a
	KqeXhC7UOeDSow3+SHDjrjBeYFZrhnbbQKjbz0vuKp8OXcwRUWoqXcIXRgajN91+W6xNpA4eKJ2
	l8GYJmFga3P0/60NKirpeRV6iDCuRqLxROLg26QSje3Ebq26czXeHV0nsEA1rPTNrRBznQxC0WD
	rf325D1kL0EOP7x+emt5SO1O+ovds8e60jQ==
X-Received: by 2002:a05:701a:8155:20b0:1bf:6d99:e6f7 with SMTP id a92af1059eb24-1c14ecb6114mr6581355c88.9.1797850867842;
        Mon, 21 Dec 2026 03:01:07 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm12909219c88.4.2026.12.21.03.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:01:07 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Midgy BALON <midgy971@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Weihong Guan <weihong.guan@gmail.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v9 00/13] RK3568 NPU support for the rocket accelerator
Date: Mon, 21 Dec 2026 20:00:33 +0900
Message-ID: <20261221110033.22844-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com> <20261220231308.40951-1-midgy971@gmail.com>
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

Hi Midgy,

I tested the accel/rocket patches (05-12) on a ROCK 5B+ (RK3588), built
as a module for a 7.2 kernel and compared with the v7.4-rc4 driver built
the same way. Two problems showed up.

09/13: rocket_core_detach_vm() leaks a runtime PM reference.

	pm_held = pm_runtime_get_sync(core->dev) == 0;

pm_runtime_get_sync() returns 1 when the device is already active, and
it has taken a reference then too, so the put is skipped. After one
inference and close() the usage count stays at 1 on each core that had
the VM attached and those cores never suspend again; every further run
adds one. With pm_runtime_resume_and_get() in that line the count goes
back to 0 and the cores suspend.

11/13: the error path of rocket_ioctl_create_bo() oopses.

	err:
		rocket_vm_put(rkt_obj->vm);
		rkt_obj->vm = NULL;
		drm_gem_object_put(gem_obj);

drm_gem_object_put() now ends in rocket_gem_bo_free(), which
dereferences bo->vm and undoes a mapping that was never made. I hit it
through the -EAGAIN of 08/13, with a reset pending:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  pc : rocket_gem_bo_free+0x3c/0x140 [rocket]
  Call trace:
   rocket_gem_bo_free+0x3c/0x140 [rocket] (P)
   drm_gem_object_free+0x24/0x40
   rocket_ioctl_create_bo+0x2ec/0x398 [rocket]
   drm_ioctl_kernel+0xc8/0x138

The task dies with reset_lock held, so every later create_bo, BO free
and reset blocks until a reboot.

11/13 also does not apply as posted: the rocket_device.c hunk header
says "@@ -28,7 +29,7 @@" but the hunk adds two lines ("corrupt patch at
line 29").

The rest worked here. Recovery from 93 forced job timeouts is clean, the
iommu.c:157 WARNING that the v7.4-rc4 driver gives from rocket_reset()
when clients are killed in the middle of a job is gone, and 12/13
returns -EINVAL/-EFAULT for invalid jobs where v7.4-rc4 returns 0.

Thanks,
Sidong
