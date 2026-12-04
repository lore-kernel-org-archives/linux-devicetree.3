Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394985;
	b=yo3nnfLbrYz/pGQ2Zul3PjV0uHorjCDVZYLzS+esU9xxRCrmenevsSRrwWMLeTS1LFV7
	 d94yZT36HWuZ7A/NCkJFMen6CdY/tYP822PH+5QM1YUA6JbPecurnVBgHRQ13WWt8DKDm
	 NuoDSG96RI90Q9V2Rdn+xnA74wKyuQcnaSlIc5NRWdEF8p/jgjYJ3oU9H0DgJmBzkcFVu
	 YLK3BLP0uG3qdaohwBRTX46qu5OJgqsCk116UMrUa/zpHrYkeeWo1phOPQJoQy25rl1bc
	 inOYxLJUwK05XsMyVpggCTc1nGFP+lHX3hp7zgr8hH4c68LAj/e7IBjGxwIFx+eodvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=;
	b=PD9K9+ET/Uko/W8TmdcZF9Suj/dIYc5PUE0+rMrv5UZLmJGnAi6K4vIYbF5dQDNnOasv
	 XpYdHyJ9cC8WlsNgNSxHbwdodBsB3gfaMDFJGUNd+Pdd/dE6LKbskLgXMO3BcE6Gt4QOo
	 7Vprn2yWoVwwLZdXlKTaYuouSvaCutPFvzxL3scgUjDsDZgl0pm0eqy3H3u9VqsAzvHU0
	 sDZPovugV3DXIAY3LDvX3rSmoi1rbIgXYbZaoPlr9ZfDpKH0d39Wb0UcK2M4T7R5NS1aB
	 1YGWFW/T+vPNc0J0lJuKWfUF9lM+ooNrF3mUcM64kBNmGd5lx55vh5YsBHqlcbQE25Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	dkim=pass header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=lPpeFH+W;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDB1606A322
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 14:36:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BDB1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=lPpeFH+W
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-6ddef424972so758044eaf.3
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 06:36:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796394984; x=1796999784; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=;
        b=lPpeFH+WsMWtHM9vzMLCmnDLg+4pAWEv3DJYgEI8c4VWDWowyCQYiL2iQWyvKUOHZB
         x1W/pCNQ7k1dS1/eTARbaUYMSBry9Av401QDQkXS8NsjrIHL2X6hgDgLaLyDY5VcKtfW
         /ev2ZWf6kUYexVEo+Dox+wSVoT5p6D9khHAD0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796394984; x=1796999784;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VXTopgTfhIEY9hNJBJ16wTyMxunoHmb4z98ux6/hX2E=;
        b=b15Ua1ncSDltyKBOH5+9dqNimC1X+URbVTFYLW66KMkqI11akaifoBXDERWeFhARjR
         qSg/M4iqW8bv7MtGXriGiCfg7dCJPQHRtzmuAjq+9KG+3tpfQopZAgdwN5g2PYm+6JBW
         mU7d1kS05hzQt3eWehXN7edQMfSM4CssoOwWyyRMqotYf4I9zJg2TljZafEimPABuCDG
         z2M2nbVnE8qIfUhZMFvm+bG+QBeszuIwYLe0G7d1bMpdYUYs1EJJdKCKY1+vGgbOCa8N
         sQvMVGRjfk1oeHDogq4DjKGjnsBOxZYRUIGzynCzTyQ19gRRZ4nqoOMUV4oWFUVi6awv
         5fEA==
X-Forwarded-Encrypted: i=1; AL+hErEFF/heic301pRnT2GvaogOwcauMwJokFraZ9+qkKcNC1x7fZC27USyWPa/GP/52IWgjJgaof8xGMDk@vger.kernel.org
X-Gm-Message-State: APuU4Z8xqzv/4pdG3NzmqWciY8fWneKbQmaq63qzEfK80Wr8uDfmmcUl
	hUbyw75qPyt+8hci2pW/ppf+bGWEYCqhRCJLQgsCwlX75kuWSqgzT4i3vaIAT5sCpFc=
X-Gm-Gg: AZFdTZdmDGKnfNhxl8EdW5/W7JblaFpFXWK6Pg1QoU8H7zbnAf7HDhA9S+jNUCiHJKr
	sbi87KK8xeRjzbszqO6EJKQ0YPDN8RUOlz8nY2HZYtgwRXyPdOpL10J6sBtpPUUjKh3Wk6u19Se
	HwRiad3Rhw1thiGqBjzakeMod6zUy2zANoVBZmp29331btVoCYhdt9hur987hA4js3yTCk1hkq+
	9yvgcxDj8srBK1D+BikcdoHRcF3ouqyzx883GsB9S2q8p42Paju6UgEp0UCa7/maEp9gdShMKHG
	rF6TCVVAvEG23ILo88a70fVfLUSyI8rJ3NuAmBRmDMwxy/QuMkyV/+D54XShpqZHkczlq/eSxpt
	H5WL6KuLow5RhZRBJDntxqk48ufbreosgFGWMSOc6uuChTf29l/0+BY8Ist+UhhacxBvev1RxNY
	uyFcX0SLNeYw4l+8vRk5lMHbqJ6IZHmkbmJuZ8ldlg3mrL8IxY0gVw6ToqEffiWoLKke4jzDbqf
	zzjSpBnSjFsuC37ks01YDuHUPBYRDiquLrD5Xo8bVH5tyVz1GRZ555Zynlz4HNOE17v4CzVCx+U
	ZFukEdlEBu2YnYHpxBhVPXCR0LSSz8qsIllS5Jh63a9Y1sE6aUdKWyeGDI76ikxXhA48wnZLA70
	WYV73pV9AaTD8
X-Received: by 2002:a05:6820:5711:10b0:71b:cfa4:c1c0 with SMTP id 006d021491bc7-71bf208a789mr1314021eaf.46.1796394982139;
        Fri, 04 Dec 2026 06:36:22 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef14b2b4sm2708684eaf.13.2026.12.04.06.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 06:36:21 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	p.zabel@pengutronix.de,
	ogabbay@kernel.org,
	zhangqing@rock-chips.com,
	ddrake@baylibre.com,
	royalnet026@gmail.com,
	ulf.hansson@oss.qualcomm.com,
	abel.vesa@oss.qualcomm.com,
	sebastian.reichel@collabora.com,
	chaoyi.chen@rock-chips.com,
	shawn.lin@rock-chips.com,
	finley.xiao@rock-chips.com,
	diederik@cknow-tech.com,
	alchark@flipper.net,
	leonard@lausen.nl,
	vlwwwwww@gmail.com,
	jeff.hugo@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v18 0/8] accel/rocket: RK3576 NPU (RKNN) enablement
Date: Fri,  4 Dec 2026 23:35:36 +0900
Message-ID: <20261204143550.252679-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1795478392.git.gahing@gahingwoo.com>
References: <cover.1795478392.git.gahing@gahingwoo.com>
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

On Tue, Nov 24, 2026 at 01:01:35PM +1300, Jiaxing Hu wrote:
> Sidong, could you test this again on the RK3588? The reset and recovery
> path after a job timeout matters most, since the deassert order has
> changed.

I tested the accel/rocket patches again on a ROCK 5B+ (RK3588). Recovery
from 474 forced job timeouts, 381 of them with 6 concurrent clients,
MobileNet inference, runtime PM cycling, core unbind/rebind and
GET_PARAM (returns 1) all pass, with no warnings.

For patches 4-6:

Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

Thanks,
Sidong
