Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408713;
	b=gjLHOSrUPmvcTGWwGdL6sFkyq3Km26Qnmj5bj/z1EtDozbVWBXQqPHDQRs8U1heI/zn2
	 vM5A5B0zeCKYY+vzk+CyfHkEdih1/shr9cNKfX+1mxTylGI4K/2b3t8S6yZdmvG63aJnU
	 jqlrsTP0t8vvb2/N62j6nAW5d+6lv1Zr1Yn4p1aAPcPKJZ7PcxXAOuZVGYp5BxmXDaDfS
	 7oHuS4T5uGAiS+ZeA9gRmjcgdgFnFJf1E6lFAO4DikJ57hRBnNyA16XhaH9y9nP1QFKs9
	 nfXRSN2vGE7AVd1XPARchL0SYHRi034S9YySGM8TkKaqSSEOPkz6vTJRSdga/tCiXBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cds43oze4SwCK5e/PNaZWjSivYMyehB3Zo8i75HVqxk=;
	b=G6X2xX84LsBwCnq+etnQ2DAoNqzSF6N60q6tRbF/6L0iQUX3SKr5LVGmndclaHWPsiXh
	 fpJHybhM0KDYX+5tP86zF57db6e602CoV+viG3ZgyyecgT/PLlcNuLkbfIuCab3D7SoUD
	 BJ2cGiNN8NUHOfZHCJGQqcR+2I7PHevBAhqpSyPwVFw9gGb47pmhPql6yd2DNlQeXpkL7
	 p9bZZgCw4+TmJyVo6hkopym/RqtyOI9x5SvFt/G5G4lgPa1qcaDKm7GN/I9sxC5ymJ/TH
	 Sz5gHpyUvO6THkQZGkZCPQj3ZOn5auDXzgByS40eBmJLjX9rHnrc9tSfk8a0YWR+lOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XSMphxzD;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82D760A261C
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82D760A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XSMphxzD
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so535547f8f.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408711; x=1798013511; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cds43oze4SwCK5e/PNaZWjSivYMyehB3Zo8i75HVqxk=;
        b=XSMphxzDwLi5OG1J777SI6VFDBPwwWv/N6YGoegsR45lnROSPoXnkKo8J2W1n1jztJ
         oCNwbPgtosrc47ZSnonQhoRv5u/f8tPpH0Hn91bE4PYiD8tzpenR56Pz7OHhzgjEUcgN
         kH3/HabQ/YaiE3E6TM1K39qZMlCsoLhc/b6GB8ZG8tiYRdOqh10b5qgtQdSAGjxL+WBL
         +YZTL/fzCPefoI+T6jnHwPtis+AmTn2+pcZ8Tcf930viwxuWyt83BEbv2mVRvxp7o6bf
         MMXUobl3x7CKLmhxCEvfArBxB+SKmXBPM/teyZpiyy66n09DYtZKswpZ0HMDkTheV8Dv
         gqPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408711; x=1798013511;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cds43oze4SwCK5e/PNaZWjSivYMyehB3Zo8i75HVqxk=;
        b=Hj+TN6ptJ9f0sqBcW+RiINWrbTjvF5M1SzV8zagkEOI2WtwnTyHbarIyja7FJynsXi
         LQ6hNzSNngnQQGCQhF5AvRAknTr9xOGJ4lipdkijTPOVrP9MLH2PALVO2jOJfkietO5w
         xVjtRSk3L91P/JAblTHsHmHFiitIi8Ciwv8EldbBJLoyxR2ZE8DJaIO0hhncXFFGrkVA
         NK3Cuabd+2QAPsFn92j/KcG58AdD/PWgm8jVj2mnbciPAQxIyrnuJnVZkw/zatk9j5GX
         u7Vq10FG2aKSffE5FOr2lzXFarj874Lvoslofx64E17kb7IcYWSKPM1ytlyOXI9wEkmI
         Pc+A==
X-Forwarded-Encrypted: i=1; AL+hErER6wF/zKoVm4Wt7CqOiv1iVYW7eWQbKfo4myNva7Os1dMwcSMM82lVy0ojWzY8XRZ3VQzKeEv+REQ8@vger.kernel.org
X-Gm-Message-State: AB4q+uEEGI1ebK7E6oqyL6e9jJF94uA6aO4HXS3Hi31hHiyzoeJIHP+E
	3Ftl1BDqMFE1FTUFv7vgV5u6G3KUV/jTDjDW8LHmkE6oiUN6GG6lVDrm
X-Gm-Gg: AZFdTZcsgb0W1HrTawc8Ts5QuHNF46CCBqXp0ybEOAjWbLLr42Nql4NfZmyh/TLFCpm
	bvKBdBVWNpIlOP0G1Z8EPdsx2yDb6/mQn6hHQHECBfAJniHzSz94kVQXwOCxFvvCxu3LaiEQ/3G
	IxG4UG0vXro+cFhX7/pOLuRiUmK2kEx7XYkWV6DwwTDO0IU1YDtKYk1yEwXWPQy9I1t6xmyw7bY
	JGmlHEOpx/frxfQ0/GiVejHDP9d8yRT6Z7NGOZ+L6lLzcTDHN0YhDoM3lNWqWLrEKFK00/c4wUC
	3bb14rfSdTMOfIV/QEziSRkeVgL8cPjxX5x70YHN/AoYUE0zwmHJOW5zgy/Ap4wt8oO8p/Zh32R
	vUq8MN3GDqc+5Jo9ksUayWbHUrhy0/+s/O2qKJ1ADj3Ij1oZfd9YVrpaPyXvvqn7j9GHLJrGO4t
	8MQMhsTQeG919FGa1LHFWqsiOSaR3hgvIyR8n477w7ARWW7qOiN3XkQOf2iG5YNS9vsqTdf4rOg
	67q4nxCU/Cc+Szs93Ij4NA1AC3CQV8uIioGdL+aM2JiFhgV9gb3jnHuNG/fEuo5a7cwWSOlTBPU
	C9xyfzR7WwS2KCbKmgU/U9t8/wv79uz2yAfJd31jfa+YKZwgBs3EMa8I6utPpW0Q3Mk7OcZ9lKo
	jj0x023KzJk+6GJFXIRiK
X-Received: by 2002:a5d:5d81:0:b0:4dd:cb63:db6b with SMTP id ffacd0b85a97d-4ea7f94e40dmr2828026f8f.42.1797408711070;
        Wed, 16 Dec 2026 00:11:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:50 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 07/13] accel: rocket: Add RK3568 SoC support
Date: Wed, 16 Dec 2026 09:11:37 +0100
Message-Id: <20261216081143.2332759-9-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; leave its rate to the device tree (assigned-clocks) and
later to devfreq with an OPP table, as on the other SoCs, instead of
changing it at probe time.  The NPU works correctly at the 200 MHz
assigned in the device tree, with the power domain doing the power-up
and NoC de-idle, so no driver-side clock kick is needed.

Powering on and de-idling the NPU NoC are left to the power domain
(genpd), which performs them when the IOMMU supplier is resumed, so the
driver does not poke the PMU directly.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index c2de13f6f..ac38dcde7 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -253,12 +253,18 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5

