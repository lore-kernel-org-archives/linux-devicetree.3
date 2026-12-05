Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796484115;
	b=vo2SDMWipCTFrVnbg2CU4KCNxgYl+11CE6DWVirv+tcEM7HkeVRaFQkWuQ0QBOl/HuT+
	 2+IRhFVuPLK2JALr0k+FN9Qxsxqpjymn/zQnU9IMZyxhUzXCBVvyY6UCab+Dudyz6UWb+
	 2Q98QqEfEescw3eEW02FBP/aYGR7qCCUHD5/z0C7RBXF0o1tykRbFLe9UVRyHdNyOr00P
	 eBXZgsk9t7QZXE+wchMNDm1haM6ZooRVjmFw1ViKmr669270RguoYa+t4dtk9Sf+1rBxF
	 wI1JrYYOyyKsPbWxznGOxLkGmHoCoE2K1jbkTCfvJGFVn+6/iDHvCY6IyWpz2vkZmUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796484115;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Gi/yd+R34QhkuT5lC/uS0HcDssmI9SkZcWYAWB62nH8=;
	b=vxjc1As4MN19uflqQhm62r7tkVhrSjF7njWAzL67fk9xp1dydz6IdrGcAsg5l2S1koJA
	 wSh3Ve0AWSoupZMwLC2m1KaxJu8jzHltV8BObl8g16pSg6kh7xqjcXsbTqwDrxUWpGVus
	 MeVvqtFkBBE1ISbEHwhLHKWT+yM5LKpcAMqGqcMZzsyq+Zaz2UmRPDYqN05pFNZD/K5nD
	 zCfKk55rzqxG0tPKl1NPNbfcPfdzoN6KZqg56HHF5KH2SZojMDIiLEpODegFY60+42ZqK
	 RTYlUdhw11laAXPpoXm1z5QLDcpzJjLdevCkP4ERt4hHJgXK1M3swp7g2kddRtej+3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=DuG9CFA0;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7120B606A322
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 15:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7120B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=DuG9CFA0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Content-Transfer-Encoding:Content-Type:MIME-Version:
	Message-Id:Date:Subject:From:From:Reply-To;
	bh=Gi/yd+R34QhkuT5lC/uS0HcDssmI9SkZcWYAWB62nH8=; t=1796484113; x=2111844113; 
	b=DuG9CFA0pke2zULsqOcN11ez7xUo5SIsEJK4XMoF7Woayc5jtLkyodreLxKpAUHybnXJrkN5Uou
	H3vuNTR+DIBOROLvpGa0xYH5+ILxYtX1JCqMlWKcsNyQtRocazT27yTAVmiqgp8ff84SRmkU/nCWs
	knDYm0YZ+757BZ3rnO+lXyW91j5B1uxK1QJtdwmem7zDJ8eC9l0R5Vcv1yIPTQFMVlMRC4/ErDMVH
	Y6NJzSZtgTWv4EsvCysSaDtXlAbvNT3TUmupFbv98nIqJ+LvI70lzsszPr2jz0n6WbEBewdwAGYpN
	8DrQ+rhORcxhPs2iNR3y4LMP5boeyxj/+0BQ==;
Received: from [179.105.94.163] (helo=[10.0.0.1])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <mcanal@igalia.com>)
	id 1xZraB-00000002TiJ-0DG5;
	Sat, 05 Dec 2026 16:21:51 +0100
From: =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Subject: [PATCH v2 0/2] drm/v3d: Remove V3D 3.3 and 4.1 support
Date: Sat, 05 Dec 2026 12:21:42 -0300
Message-Id: <20261205-v3d-remove-33-41-v2-0-b87873c45c88@igalia.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNywrCMBBFf6XM2pHOJPW18j+ki9iM7YBtJJGgl
 P67seDK5Tlwz50hSVRJcKpmiJI1aZgK8KaCbnBTL6i+MHDNOyKuMRuPUcaQBY1BS2j2nbXOkj8
 ahjJ7RLnpa01e2sKDpmeI7/Uh09f+Yvwfy4Q1NkwNX21jnT+ctXd3ddsujNAuy/IBY51JOrEAA
 AA=
X-Change-ID: 20261120-v3d-remove-33-41-37c44a41d932
To: Iago Toral <itoral@igalia.com>, 
 Florian Fainelli <florian.fainelli@broadcom.com>, 
 Melissa Wen <mwen@igalia.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Nicolas Saenz Julienne <nsaenz@kernel.org>
Cc: kernel-dev@igalia.com, dri-devel@lists.freedesktop.org, 
 devicetree@vger.kernel.org, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2125; i=mcanal@igalia.com;
 h=from:subject:message-id; bh=sPsGFboA7O7qeP9q5fzTsbpf1rfAsYPXqbi0HmX5bBs=;
 b=owEBbQGS/pANAwAKAT/zDop2iPqqAcsmYgBrFCwKt0m+FbRmJlky7Y99d0tkcHGOne/6peeGr
 j5HVtLZJGiJATMEAAEKAB0WIQT45F19ARZ3Bymmd9E/8w6Kdoj6qgUCaxQsCgAKCRA/8w6Kdoj6
 qmZAB/sG53k+ZoeVTXYX8vYrX4zTNIQOtnLzA4IrBxi3PihRXH+7jDnaomtvmF58Iz9rRbU5PnD
 3mJNMV/rsAkLotaMAh+rO3NoC1NkdF9BQbunppTMqdiWoJo0wa+Gw1+DsiSZyatpYmLQzMrkJ0b
 ioh3z9mBH1MYbgWJfztUtz4h9L2DN6L67otWMXIr2fJiKjgeg+9iOqRj7G+H2oEFGfNZIlfjU41
 aqwhljB04OZY+jqK15wHDBk5p4MFUdlD2O3RsI6YfHOTH/2KTwH//IH8M8Gz05LvTLECjuRPUZY
 6c8QBJW8fG9SWOkntC1X07CrCRzJCldFlV/rSfoRn0iiL9XC
X-Developer-Key: i=mcanal@igalia.com; a=openpgp;
 fpr=F8E45D7D0116770729A677D13FF30E8A7688FAAA

V3D 3.3 (BCM7268) and V3D 4.1 (BCM7278) were deprecated in v7.3 by commit
7ffcc4fffb45 ("drm/v3d: Deprecate V3D 3.3 and 4.1 support"), following
Mesa dropping support for them in 2024 [1]. The deprecation warning asked
users to report on dri-devel and no one has so far. This series removes
support for both V3D versions.

Patch 1 removes support for V3D 3.3 and 4.1 from the driver.

Patch 2 removes the BCM7268 and BCM7278 compatibles from the DT binding,
as there is no upstream interest in these platforms.

[1] https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/25851

Best regards,
- Maíra

---
v1 -> v2: https://lore.kernel.org/r/20261122-v3d-remove-33-41-v1-0-52152b454ad8@igalia.com

- [1/2] Add Florian's A-b and Iago's R-b
- [1/2] Remove stale V3D 3.3 and 4.1 deprecation notice in v3d_drv.c DOC
        comment (Sashiko)
- [1/2] Add a note in the commit message about V3D_MISCCFG_OVRTMUOUT
        (Iago Toral)
- [2/2] NEW PATCH: "dt-bindings: gpu: v3d: Remove BCM7268 and BCM7278"

---
Maíra Canal (2):
      drm/v3d: Remove V3D 3.3 and 4.1 support
      dt-bindings: gpu: v3d: Remove BCM7268 and BCM7278

 .../devicetree/bindings/gpu/brcm,bcm-v3d.yaml      |  87 ++++--------
 drivers/gpu/drm/v3d/Kconfig                        |   6 +-
 drivers/gpu/drm/v3d/v3d_debugfs.c                  | 150 +++++++++------------
 drivers/gpu/drm/v3d/v3d_drv.c                      |  46 +------
 drivers/gpu/drm/v3d/v3d_drv.h                      |  17 ---
 drivers/gpu/drm/v3d/v3d_gem.c                      | 120 ++---------------
 drivers/gpu/drm/v3d/v3d_irq.c                      |  17 +--
 drivers/gpu/drm/v3d/v3d_perfmon.c                  |  10 +-
 drivers/gpu/drm/v3d/v3d_power.c                    |   1 -
 drivers/gpu/drm/v3d/v3d_regs.h                     |  43 +-----
 drivers/gpu/drm/v3d/v3d_sched.c                    |  18 +--
 drivers/gpu/drm/v3d/v3d_submit.c                   |  13 --
 12 files changed, 124 insertions(+), 404 deletions(-)
---
base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
change-id: 20261120-v3d-remove-33-41-37c44a41d932

