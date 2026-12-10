Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.34.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918754;
	b=SE1NpEigOcP8mNIuThUVOQ6wOt52omNLQtSj3xanVVgnV0H5e08cjNiFXPaQUGhUJ93S
	 qECkPIuHY8sMOpXh3uSw1p22vzagHzMFAaDr8XNoH2+LtlvjEbYKqQbWFWy2TyUOkS6ZT
	 u/XS4cjEmCLLSYIqziwPrVZvwqYxzRPw18DVSLiOciuGOY0tt+9oSuLSmt77TRwiHfs6D
	 RoAjBakFoAu3G928TaATdk8isrmrIr2CWMsHaFAfahKcqTDs7XFFESZrZLTQrjSZtysch
	 k0BWaD0242rvyTW1YKC48M/Q+sSJHKdEpQiG4BEe+r9wSzgWPvS66KQuUaSpeRJgYwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918754;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=t5IOtqMzUKg/xFauST5B0Szg3ZH1vg7zowh6DVM79Vo=;
	b=hKm/rLm9TEKjvqRP0Rxko8JUAp6SZm6c7LEFAEx5TAaDjNApJKNU0oj8ueGcldrt4X6C
	 j5fXKaCLZ9HHrjl0nE5n0zCnyEZHuoSN+Hwe3M2OeON3HQ/pIELMBUOacvM4TK686/Gdf
	 lhhCsev0Bqbz1lbtkuY+f0hPYkhIuJWuh9Y6yqOF4LT/PfrG8xlOg6kEaUMhnSBNePuST
	 ECmoCgEjwLh3+Gy9amsLrAm+PZ1nh1J4GHLBHJr5O/ybVx2Kil5pH/xXFrb9/aigUw1ud
	 8DjoBBq/yBG8hGeb/gc5SlTGqk6/SF0kZe/IM3inalrWz/Z+YCrqu32vWpPgZurnHpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.206.34.216
Received: from smtpbgau2.qq.com (smtpbgau2.qq.com [54.206.34.216])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0A0606A68F;
	Thu, 10 Dec 2026 16:05:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E0A0606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918729tf0a5f721
X-QQ-Originating-IP: GUbZOdPBpPh40ZAUIilPwg6sAc8NA7qNvax++cAJJJk=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:27 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 8826607399953311421
EX-QQ-RecipientCnt: 14
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:11 +0800
Subject: [PATCH v2 05/10] arm64: dts: qcom: kodiak: Add I2C aliases for CCI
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-5-213d08b9c7df@radxa.com>
References: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
In-Reply-To: <20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>, 
 Stephen Chen <stephen@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=820; i=sophon@radxa.com;
 h=from:subject:message-id; bh=N4QOa2Gch9X6lWJUop42ZXD9rtaqpdu7Y4Ep+TBnAmA=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3dOn3x7ouRhD72f3xJftHJxx3iJ3r04935/qlfJv
 Vn2pRemd5SyMIhxMciKKbIoxDPMZa/MvfZUrFQPZg4rE8gQBi5OAZiI+nSG/37Pzs/pcti68viq
 tpkN9w8sf8sp2lktGJnbydpvt8NSeBfD/+jaV+LHN35WZX2/ym2ezu6Ggt6nW1sD/mnVdXz5zrH
 zMRMA
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NvGGTAUhB2iWTIDzeHWafN+UicnxReeK1ou3+vhCidJsL3xkLtEUbgjY
	9+NvmAqm/a9uQZZWj9A02pxNHAup9kFOmJnpRSZEbNCFJ7GNkBt9TdlbXS6h+OMMni4EXGH
	qdNslvQD9tEcMZkPlX0KU6/km4Xe9bqzLw+Y/h6rFJvIK9cFr9ja3YdWm6aYacG0FxMuZuy
	EZVWKO9OBEzXuvmKL86K4eV6zB5MWOvrJLDo+dnBk0j5vDJ2QzMqOja7kivZ2W3PC7egld4
	ioeqOusBjAQE8nXzdFMsMBt39AIcwrbTiqIWlGX7PxA/4AYnL+1mul0IzHRTl6tHWU7GFgx
	TFq/3uSLolKCu9gUxxvwkpuferGfqh/KbPoVV6IjJexvWoOHFvhU83L4eUc6FptxffaWt6M
	poT0P1VD3ypwB+gfK3ggRKR/Goqa1zEki5S/0XuSDoUjn99ekI4WrG2iOI4vfsRDvZbMi0C
	k82PW6z4KI8Gr9SAqybdkRj4/Gh1V7XoDFJycXkfMDCRE/Pb0aIYS1vO7r9LLQZTh51QI5I
	uBt39u/OqK4z/JhVFv3fZ+wqdQM+Gzq9n6BJR7ZDuN2OWLts+LE8RtQ1GWIzDxQQEY7QHs0
	iNCVgyVsr5fFrlDZnGgVMY3bb3RNpH0CivQYnBY5hORJx+pWhs5B9IGSoOBx0/4afnXEX2G
	EKqOVg11IEc2Tne+Yu+LOkKfvgdTF8TuxPO4zKNUvZlbe6/fwv/kG4rL0gE6fHAiqBW2wyH
	UKnlI6czjphgbRCJ+o1e2GMfqHDPyeZhs+1BfMS8vHltTX+mkByawmkNZlYAhTHF0WBx2Vc
	CtkAd7Y0Z3wG0in/guBSeXTOsd90/tjuUdv5CbF9N6gu0EuRQhWLVNa3jCYWX0lh/hp/Bam
	lhcTCnxUZH3Vs+wy9xL4nXSWGCZWl3gz4rcdV4HrGOwQ3CXRWyAET6rcDumG/rIirvIZxN0
	lufbSzAjIM4QUfqCNlNeRgyry66DcCmt53TxMhHQDW3afamIvRdEIPME5i+LJSnLbdd95qy
	OXuVG4qKarBttohiC8/HtL72e4os/dTcqL1Pzer/sybOc7OIugiPX2MUINq74=
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0

From: Stephen Chen <stephen@radxa.com>

Add I2C bus aliases (i2c16-i2c19) for the CCI (Camera Control Interface)
I2C buses, allowing a stable numbering of these buses independent of
probe order.

Signed-off-by: Stephen Chen <stephen@radxa.com>
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 arch/arm64/boot/dts/qcom/kodiak.dtsi | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/kodiak.dtsi b/arch/arm64/boot/dts/qcom/kodiak.dtsi
index b1d56f0b04bc..5ebaf63312f5 100644
--- a/arch/arm64/boot/dts/qcom/kodiak.dtsi
+++ b/arch/arm64/boot/dts/qcom/kodiak.dtsi
@@ -58,6 +58,10 @@ aliases {
 		i2c13 = &i2c13;
 		i2c14 = &i2c14;
 		i2c15 = &i2c15;
+		i2c16 = &cci0_i2c0;
+		i2c17 = &cci0_i2c1;
+		i2c18 = &cci1_i2c0;
+		i2c19 = &cci1_i2c1;
 		mmc1 = &sdhc_1;
 		mmc2 = &sdhc_2;
 		spi0 = &spi0;

-- 
2.56.1

