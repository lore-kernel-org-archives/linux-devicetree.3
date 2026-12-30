Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613140;
	b=Xyv6pd1W8ZEg1eQ/Ty4VdXesWvJHnHrHC1RJrrJcTKTzjzV6R4Zp/2drTiLKV5D4MdwI
	 xYDjuTF50TN8E1Mc4oqVngkJF1f5kV8Uxbkqmh0LDbEXqKu+AdJNBZkfElzNzLni0BzIy
	 sb6bSh6IlnqgALEVDzYVnSEHph0XpzA9Psdt1ez1OiW/XqYuPkNlj4XNODBYFRVUmxsFQ
	 P0aP/CYH4QtZDIGjeoun2OxhVfe8XHA72RbIFZGgK4Xv7Th8VerV+1GIHNR0nplN52yF7
	 TZb+hcluDYB+dfRP86OjRV1o3OM/wm93c1qPrI2purhd7q9ttasv19eFKs+fyD8pYMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613140;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=b9/WBOsVGJEPEFAWSC5hhdB+0y3TeO2zqUYU4M3KC40=;
	b=r6Kzg/FaY1Sv/sCw//Ln4rG3N7ygTAg6V9qek9YTBKoK/COdGaBN+TdluNhVM/4D8u9a
	 nZAs0r3bboqyV92urlvd7MXrHtlte4tC0n4ng25jFfVZ2+XUpaReuCtookPuibjpZDJGM
	 NKxIK69zIHiiTid6iudOwqsLRMrVwu1UeoHVRVgKOh2139R2qp+8aQOqB7LEw6Z6e5p3w
	 vE2bJOBlgYL3fA1GJEhT/NhG/LyKT6CPSu8eGC976QpAmziGzJpxugqkums/7urnlggk9
	 lBekPDEwSfp1k7rI8e7x+k6g1IRseHBwUmGysOP/NG4EpaX5AqH5prJG/fVgWYhyqUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWkulUup;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LrxVVobk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14FF5606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:45:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14FF5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iWkulUup;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LrxVVobk
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6bSU62064554
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:45:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=b9/WBOsVGJEPEFAWSC5hhd
	B+0y3TeO2zqUYU4M3KC40=; b=iWkulUupsJkB/R2aF14M3ylyGHUsJQx5kz7Xft
	DDGSN/3Q+YeB216GCRb4pkDJeul6iyV5iDUGNcEMqvmq6y6FbsTHde44O+MkLTtk
	SBOgiQvtmpmjp3mYQ8rfQi7OtIa3XQCLbawtZrc6ZKMYnA3tFLfppERV7Sd5De2p
	oZaqOawG870VZSXW4qgPy1Xvv3vSPq7J9grYyA7qXt5OP5wF3ZW9IcCROA5BiCMB
	YwFhwl2bYNSj8vlNzGN6Bym1IfZaFlpIk4xhZHktUIp5AAGPcFt1VZc4yIs7N45E
	Kk7/4u+8af6kM+GOo1MINNCWqIJtrE8AxuR3oa7S2HXRU6hg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kpbnbx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:45:38 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f71b09ea9eso102754555ad.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 22:45:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798613138; x=1799217938; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b9/WBOsVGJEPEFAWSC5hhdB+0y3TeO2zqUYU4M3KC40=;
        b=LrxVVobk/QUK6fZP5JJfotofCJY8nD/TjlELZ+z8D2pTXlpl4wyN+XaNO3uu2X9ViK
         8YB1+Kyydtfs7cBXJFRYLSN2grSLye88j7Vd6qi/ik1ecQy19zVPQ3dlhudvDgaK7zeq
         tVCq3WCFubOOZbsx2MFCNhoUzKjTMVXS/gTHOxi0jvpvs819jsI0wBmIKD58eHlfr7lw
         UlEXXgffssGzOlQYlcaWn1+mpfRyL1R+5B13QXL0NSI5d3B1gyXyoJwICMAa/IVbtCGf
         vqf9gFXj1+jr7ZeR5GeMxTARgkUR3SynvX05KLLuCcaRAjL2UNPltSeZE1id8uOXJwwD
         YeSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613138; x=1799217938;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=b9/WBOsVGJEPEFAWSC5hhdB+0y3TeO2zqUYU4M3KC40=;
        b=hLPWzqav9QJt91IHsp0/IdjA8q2rAQ5f4UpsIJ+YgjIOCVgKq+ehK4vPYeJg0k9WGH
         m4+dAA69e8O2eevDaDFX3BOfAaT9klh+drOygu75mPu7jhKlJ8cn/EmwIVGoZR0G4Ffm
         vfIIjUdzwMc/Q/GfdjhZ7itpmWdCicvMGfqCZuBfZPpudioTqBq7Lsthrc8jvAlBmb6L
         Q4dzl3qic9RR6NL6zJWOZ0vKYZx658eAJSVLoFce9F9fXsdN+Sc4MvCqa1AYiQi+maxf
         4Qcxslfk14ikUYfulqHsHBSwgjZg0tpXdG+mB53ula4PDd35+MwnhVU255vTRxckgGQu
         jbDg==
X-Forwarded-Encrypted: i=1; AL+hErGap6qvCa/f5MdangzOUqRMQKU80bjBo36r6tMqnHo/veB18BB5vHV0Lc09IkaVdNnB+qZIjab3biPB@vger.kernel.org
X-Gm-Message-State: AB4q+uGvho+DzaWwAuwCAQRVeM+1qGsaHcoTosBq+tWWWgxh1jWY4jov
	9HkUQJusTbcj5m9i9jYuXc+3++eCTwPVqHC+XQh4CnYLtejdwT9y4LBrxOMLvlCNSxg+HhXCvF+
	w7O/tKZtvUy41Fk6b+2l+BijGC2G9n1CDqugd1Iv4+G/1fV7zgQBe03wxecsi2ODV
X-Gm-Gg: AZFdTZc2dqLx/6xYYVa0KZUJoe54cANW/Y+N0GpLqBuCI6qzt4OCOmDySLmLqOANaE+
	UXaJBrwY6HMUWUwav5SRwp4clyygqpmUEaPd76IyTe/WCjxUBxEdxcQkRbLP2nAhMCgzU89xy9+
	VzeZqwWH3NsIx2DdaeIJvrBvEEFTEZXt4QQuXxtkT3FE/ITwRLnZtWBuGj+B/BcktfBAQp94/cL
	Ri4LARCcWqaX1PQJHB5+M4lsLtUwDMoTBS+H+BkApuYEimLbZCxg6fKsD58QT7dAQuGQ3FgWJ1/
	51x53n4g179t6O3BVnjWJ5NqEPn8vZoIldH/mvSLFcANmj3otP8bYjZ7jwOIwnnJ4H0bJvpU+EG
	VvIyMzJesoSfybx+yeLnhk+P/xNSXKpA7RD0QZ9AF5wgNFFK2O7wimPBWqsqcnCWBSRx+xMoFMf
	heeFEYvo2Ljqb+Yla4sY4=
X-Received: by 2002:a17:902:cf04:b0:2f7:23a1:d68b with SMTP id d9443c01a7336-2f7721473a7mr209391385ad.36.1798613137767;
        Tue, 29 Dec 2026 22:45:37 -0800 (PST)
X-Received: by 2002:a17:902:cf04:b0:2f7:23a1:d68b with SMTP id d9443c01a7336-2f7721473a7mr209391215ad.36.1798613137293;
        Tue, 29 Dec 2026 22:45:37 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f776db4c6bsm168282515ad.44.2026.12.29.22.45.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:45:37 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Subject: [PATCH v3 0/2] drm/panel: Add support for Novatek NT37802
Date: Wed, 30 Dec 2026 12:15:29 +0530
Message-Id: <20261230-jshekhar-nt37802-v3-0-4dd8e67520a8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIqoNGsC/33NTQ6CMBAF4KuQri0phfLjynsYF6UMUhSqHWg0h
 Lvb4sYFcTPJS958byEIVgOSY7QQC06jNqMP6SEiqpPjFahufCac8TxJWEZ77ODWSUvHKS1Kxqk
 UkhWVylSjgPi3h4VWvzbyfPlmnOse1BSc0Og0Tsa+t02XhN4f3iWUUVGCgKKtuRD5ySDGz1nel
 RmG2B8SVhz/daodh3tHllBB2yhZN8WOs67rB4jKANwRAQAA
X-Change-ID: 20261104-jshekhar-nt37802-a5a079c4cdce
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jayant Shekhar <jshekhar@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798613132; l=1806;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=L9PVY0MLwegL3uiaZP45HTBFbbgqvo5KqJVqb1hF9JI=;
 b=wP8k0VAhrI/MppQEeWom5nVIqjGzVzX1JHVfrBIqVszowPg8pa2ATd0ImigbNCbHkIjxcCu74
 vPplYYy+6CqAAzfoo1Dt4ykKiMTXA3Rhcg24HFirJYGTEF3tySWShjt
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-GUID: ZMWDxT_y0bg_Ze6GMCPn41p67cYxFyob
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX6HVG1jgoovrD
 JvWfk3Rak3AR/HxWQ5rShLTvoG1g1IpjPkM1QOS1iPaQF3FipdOYq7JLfCZq0IEXLtfa0a7cZ+3
 Pk9j/MnTLyENE2iw2qyCaHJHx81jE9A=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNiBTYWx0ZWRfX7Lcmyd6w3aHB
 4BrfPATN6AYMw8+AK5G6mu6HsFZtSXtoIt2/q5gMYxvJeOSbG8w4wtA/iX3RMV7FjYYORC/MDws
 6cxQ2ne+gel5y68wqqiZoX/6nzd74Yw0KDFZTYv0WBCMXfkywh+MTrEAn3e4ChkN74eSFkUUxdm
 oiLKhR2UoMYbiC4vt3e4YhFzGFAaKODl5vKFZ9oQwGzYK/twQtGHQNPy7O9AeR/XlYioLMHtQNE
 /Fb6EN/aVYbYQCx53+gTwWnJz3I1fNPM3iPACM+70QtPQYybMasTioYVovwHHkz0m155NAyi2l8
 8d3p2OjCZLP9uGZj3fKB+kd1EBhsUixh1jH8sj4Q7YqA2E4df45DDYrwP8T81Qjio0oZD2qk1qI
 4wcI0jhGkb932o25LW89j2shC0y9oVTDHNo7NQVFElN6Ip6ZRHCLmOXJdpX4Y1QheWrR5IQV9j9
 DxdUiDd9t3LFs4SOrag==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b34a892 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8
 a=pGLkceISAAAA:8 a=QyXUC8HyAAAA:8 a=e5mUnYsNAAAA:8 a=s5QlRKdHGtd43VHWYBMA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=cvBusfyB2V15izCimMoJ:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: ZMWDxT_y0bg_Ze6GMCPn41p67cYxFyob
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300026

Add support for the Novatek NT37802 AMOLED DSI command-mode panel.

This series first documents the panel's Devicetree binding, then adds a
DRM panel driver. The driver provides
the 1440x3200@120Hz mode with DSC 1.2 over four DSI lanes, sequences
the panel supplies and reset GPIO, and exposes DCS brightness control.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
Changes in v3:
- Rebased on tip.

- Link to v2: https://patch.msgid.link/20261109-jshekhar-nt37802-v2-0-a8e9efdcabd7@oss.qualcomm.com
- Link to v1: https://patch.msgid.link/20261104-jshekhar-nt37802-v1-0-58e5e7fb2556@oss.qualcomm.com

To: Krzysztof Kozlowski <krzk@kernel.org>
To: Neil Armstrong <neil.armstrong@linaro.org>
To: Jessica Zhang <jesszhan0024@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Rob Herring <robh@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Jayant Shekhar (2):
      dt-bindings: display: panel: Add Novatek NT37802
      drm/panel: Add driver for Novatek NT37802

 .../bindings/display/panel/novatek,nt37801.yaml    |  49 +-
 drivers/gpu/drm/panel/Kconfig                      |  15 +
 drivers/gpu/drm/panel/Makefile                     |   1 +
 drivers/gpu/drm/panel/panel-novatek-nt37802.c      | 544 +++++++++++++++++++++
 4 files changed, 605 insertions(+), 4 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261104-jshekhar-nt37802-a5a079c4cdce

Best regards,
--  
Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

