Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524027;
	b=vZNEiEx683AkSR/XrMjgD05F3Hwa4JfsFQAtTIvDRGCA/WxxbXj62kcQPrg09TZGLlZp
	 mGCbln6SPDEQPkvK17fr3UtkWlYoL8fvznG/Ql7GKVjTSyqgT8k64ex6hw/tAYPNhetDn
	 GGv4tjqbv+HP0zUweT0NX3RROP2cztnCh+Uj3IRuByvUDF66RGAEqg6Fao/zYOzGWPjwY
	 Cky7ezPsLwBextSBbz3RzerhbAOS9n4L89IHLBYvbQDu2VRrUOlXoIxu1UY3kh+dBISB9
	 RcR4brr8hHKjgaAZQ15XLc/vyoT9sApimzJfCLI71zsm+EuyodaIIPmhZfojp/PjXmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524027;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MbdfSZh/BwvrmUtwIsMrKxbNxxGWTJDOvjYMf6xAwto=;
	b=0AE4Xsr1ZkzCOssgfIKZHD+yxn6LqSQGMHSmBLEIJ51ObP/CBDhPHIX2LCzmxIAEuD2F
	 kacTGqydURqi9F2poU4FdhqqpBeMThhn2//lNQXnH2+QTTJ1vAvVexsV6TEO6oSTRac5K
	 EYRwITvG1Ku8FymOADkCFKpSDLnRvgsaiKPAQh2CdpcvrkDk9NSU59Mmi9P2CnjMs7SeQ
	 cw3ypX4o/qJmmYMyIl4e8S/+AKK4sau/adtSFVIMh7IErtXaGkLje8fQ3x3UaDJFSdKlh
	 MosafSp+aBuxK0HU/DF4lE3P4SptzQ76to8+4YlcMbL6KkJZVAN1iBFMBaOVf2G+4zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnovsL3I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4587606A6A2;
	Thu, 17 Dec 2026 16:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XnovsL3I
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797524026;
	b=1atV6o+4JPYMt0aPl+C8TlnNhQuSEH4Dp5DRVqYH8bDj88+QkUhNYZb8zk7dnlo2XjsO
	 /zRuWZYBNrcygUyHCveIgig59nrI7jOVL75zD4QHIc8781VdCqm0YOAvl6+Q3Lg2ebqEg
	 T9EEbuHLelNjE//mmlhv4LXoW5aLtjS5x0CiU/rhRVOwWSyFhkMDs19rW6NyDmKR3LiyI
	 JakDeFiSv6kHdsq9i5tYWf9/AyLjIAA76JJP8AmOrDrqTXnurBqIuLg2hGZ+oXtnFalSJ
	 8H5/z5ZEf2IX38Sk05v891JR9ayvoiBNPTScQvfQF/MZuFPPn0wIjqrVU/sMdXjoHww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797524026;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=MbdfSZh/BwvrmUtwIsMrKxbNxxGWTJDOvjYMf6xAwto=;
	b=oVTLdD4U9tdMgSrpTpGHnfeFsodyBo4NV3Xb+iqTro4fW9EvMvPo3UkTmKaNEOEW8y4h
	 LAmtIYO2xEusC4KLHXWyjzuHypqek0eSPgp6RQeg8SCH14QcVkGCv/ohrEwGjcqkG30Qf
	 sU9Ps/Lv0dnyZDPAlAjbG5o7/34kf/nHBiZ6L2zZzbUeqoLP5ij8Pu3WLW52BqEqLHs5J
	 zaK4XDQJxrzdGOObCjsw5m3BDCSe36Yiv/Nka8ea4Y+TmcEyNNxwKaKqs2o5hvxbb21ja
	 3x9Ec+VeeZ9Izv8OpLk7AariF13i4LUuLIqb448DFa/kNLtmz5f0MfQUugAWWBnyX7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B191B1F000E8;
	Thu, 17 Dec 2026 16:13:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524026;
	bh=MbdfSZh/BwvrmUtwIsMrKxbNxxGWTJDOvjYMf6xAwto=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=XnovsL3I4ZkSFlhk2LyeRejJdfJrJw/sG1drZww5GOlHtAY7OxWuNs52+AEeNR2fl
	 eRHMAXzrnrkFcopNL7i6/y8EKh5xo5Vu3V0ggmrvXjp7h5YXJoT3/eYZ6rPsu4NOWP
	 yyjEnAbznPI/QE1FMnd66U7vRQqpQo9e3ZlZxpRGr8qMf8rBL9upjnKC3zeU//+1A7
	 AX+/uIkzxJMyE+NpxHVHadnAKzHQX8OPDIrKEi/CzXNLuAwvMDZTjT7SDg81OsyR/2
	 /s8IZjQk9kGEafZh5fFyyDmmjElhZ5MIHVOknjOmnKHiM1uEyHDXNbFglhYsmnQcjh
	 BYyXLK6ySEPrg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4290154DAE;
	Thu, 17 Dec 2026 16:13:45 +0000 (UTC)
From: Alexandre Hamamdjian via B4 Relay <devnull+azkali.limited.gmail.com@kernel.org>
Subject: [PATCH 0/2] arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: small
 board additions
Date: Thu, 17 Dec 2026 23:13:42 +0700
Message-Id: <20261217-pocketds-additions-v1-0-f7bb09360b0a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QpAQBCF4VfRXNuyW1Z5FblYO4Oh0M6Skne3u
 PzqnP8CocAkUGcXBDpYeF0SdJ6BH90ykGJMBlMYq42u1Lb6mSKKcogc01pUYciX2lbWOYR03AL
 1fH7Rpv0tezeRj28J7vsBCXQz7XYAAAA=
X-Change-ID: 20261217-pocketds-additions-02ec51676aad
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 Alexandre Hamamdjian <azkali.limited@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797524024; l=698;
 i=azkali.limited@gmail.com; s=20260510; h=from:subject:message-id;
 bh=BZmzQ1QZswSHoMSZfCvWWglj1baFcFGR233r12zHEOs=;
 b=sYzd/JzFosprR58o2KBVluDgqojwt08FGCdaI/7xoZ+f/4AKC/jDTXXQJy1Sdy4PtRrOnIMeG
 Ya8jAqCw2ZHDrsSLWWhqRZajvyzBjpgxPUHWyJJhKx7LEB4C4HjEqsF
X-Developer-Key: i=azkali.limited@gmail.com; a=ed25519;
 pk=I0Z0IdCdQJqNGX+FQUnXhrHg950u3cM6Xzz3YT6JOyQ=
X-Endpoint-Received: by B4 Relay for azkali.limited@gmail.com/20260510 with
 auth_id=774
X-Original-From: Alexandre Hamamdjian <azkali.limited@gmail.com>
Reply-To: azkali.limited@gmail.com

Two small additions to the Pocket DS board DT, tested on the device.

The DTB is only built with the Makefile fix from the "build and PCIe
fixes" series.

Signed-off-by: Alexandre Hamamdjian <azkali.limited@gmail.com>
---
Alexandre Hamamdjian (2):
      arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: set chassis-type
      arm64: dts: qcom: qcs8550-ayaneo-pocket-ds: add DisplayPort audio

 arch/arm64/boot/dts/qcom/qcs8550-ayaneo-pocket-ds.dts | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261217-pocketds-additions-02ec51676aad

Best regards,
--  
Alexandre Hamamdjian <azkali.limited@gmail.com>


