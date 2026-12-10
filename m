Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918754;
	b=Ip+JhwUrdGfpT8r16nGp3WPo6o16POC5riipDc3VZCKUDgevrY4rUSVzHaatpYa7rRpU
	 DbluNCyop/MbL2EuBBAc8vecL/RD7VeS3BLfG0HJ+ffvzsSG6SXJd5Hivj2+x/GSvMW5J
	 Ygrye1Wp6HOg0H4d7APsL1nvv/s9MrnwvRe+7kT6Kq0TFILHV7jCSKDHFAWtyT8rlVoG1
	 v3SeXDujac31pEX9UBQURMKnq9Q5eDyjhemheoDyF+vn+fH+0mb5OG2dVWoQG3Vj5sI+K
	 yRN9YKRExQAqXUMgr+VrC2gvzPBcdC2/el1+X259cy3gozKcdMwsUQ7fctUHUqHnKDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918754;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=5ZQ0Il6zTCr0L0277/hFmEkkC58ekDUxyuezrSZwxZo=;
	b=cCi0SzktSY8cBIqfpcYTvA4MWy76ycvSZsSs1CaEShIc16KB0gpltcNFN3G2pQO3+RUX
	 ZaL/MzvDH6sEF4rzp+p1qTEIIwR7hGFtRmcvyEUH2vcH407IoA3HoIaqZvrVEAJT12t2q
	 Xs48iLZ24Vjm3V2pO5u+8z085o/cptjW87/WX39ts0I/2rtbuGU4LrozqqLSPXtRxk2G9
	 svnsvEHc9KIfDFolWZD6wbKbDMGorN5I2O/jMKnUysskdOU/5a9myvlInoNv2TwF3JL2u
	 RJ7x3dMU0H2mWCouQ8PXGU+Y69A6cvDahtxUXBd7Z2gnzbWQkGtl4Pa/o9P+hFPRjDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A668606A32E;
	Thu, 10 Dec 2026 16:05:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A668606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918721ta202c943
X-QQ-Originating-IP: 3MNOcKWd0jonRxUh6YcBSTLZNMlM3QPAjgwIwQFgRc8=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:20 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1694824192911397148
EX-QQ-RecipientCnt: 13
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:08 +0800
Subject: [PATCH v2 02/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a:
 Enable UFS controller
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-2-213d08b9c7df@radxa.com>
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
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1365; i=sophon@radxa.com;
 h=from:subject:message-id; bh=f6KsOGVMyfGDMjsAVQ5N/x9HSWM14fPLuJ2zySjsp8A=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3euayr/OvmqDYPeVv0lD386/ZOPj3sS05Xpat6+w
 1xDbU59RykLgxgXg6yYIotCPMNc9srca0/FSvVg5rAygQxh4OIUgInsX8/wP3ql0ZyG06zbX+Wm
 nBLmLHNPqJSbOcNYdnaFwYdsA5HXlowM3Q01JWn+lfPjc/Lq9WyUs7uVjty+6r3+TcmLwIv8YdO
 5AQ==
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MPEorwW6cFo9J3wfy208RlHqJuMrg4yPg9wuehxkPTbBAMp37d3s+h32
	+jb8EA9eZJQxP4/ABcTI5sHpHLSkMhmaHqXuQU9ymDmef7CCAibfYqGtkHcUN1kCfFGkmK0
	MoFs7OljvIjjLbgcVHJK9B3MkLJt+kMX/hm05YPHkjDptwi1Rs+LbCzcnBihwUqPGDz66dr
	I+q9ti0cTYrzPuol9C6UHlcvWww6CH3pVt8LxIbHTkBAgGCOAnHT554gi4k59do9H+k3mOn
	ESlVuDoIcK90pHcL+7tpuZIzOSqw0ipchVptJtKY5AxBfiPzVutFlRxBh6zFnV5h80neJMT
	A9apk/k6AhRdqTXqSw8Em2Pkus14hlmDJrLXQ4/jIz6NQbZVEQXJi3N+/sRXFT8NfGf8phS
	9EzLtADwSBhbK4JAkC6FfdJQ28TIKUEc/YP66YMvWZfMiw448i0Ls5S67C5VSqLIquRc5JS
	HszMN/oPLVTIVFVBdwCxykEoigIWCxdFY46Dv3Jut6b3h7FeaoZmLT8K0FOiaAg4jxRUt4s
	3Ehx/ofWOCev42xP85hUiCI/cML14CWXgdueW0uQm+RdBTTkrtDdu6zdZjARHH6Ge2Th1/D
	AWMos4DZ3vWv9oVvIt7KJk5JNRDf6yaAo1RKZXEgmt/DShgv6sCU2EUgzysED8nmbU1JRnP
	+8lZnV8cwGOCM9jhUI7Vto15dk+iiLjQCTGCiciNRav+Rv1vHFYmU4ryZltm8c1ijTLv9qQ
	cIg2HjiynNLHOMfJdwvMufbE08KpO58eood6OyDs26yg+WSAgbhtYg2TejVtX3yFuWO8EoU
	O9+PtzPN8RUJL9hDtmXvvwaWBC51DmmwVHuBxTuwN/nOaUVKb/t/Af1by+TiBb79/b9ACdF
	sc11vyvGa/c6G2jbNmDua1srRXo+cQvdE+O4YP5xmq1niRwkEW/Jl98IDgefzmbirbM+rwm
	FqUNTaVECar9p8d/GXJWdW20F0DilbkiDXY1QUBJQzWrUQKp7wyo2DOTP+itrbTnaVDU0IF
	KP9vP9KWEWRuW0a2uMNp8j1XJ4Le44lBkTdY0/AbHDgAyUJUd0HrHjfJnn6kk=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0

Add and enable UFS related nodes for this board.

Note that UFS Gear-4 Rate-B is unstable due to board and UFS module design
limitations. UFS on this board is stable when working at Gear-4 Rate-A.

Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 .../boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts     | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
index 45c7b8c2db6a..6372b6a9538e 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
@@ -975,6 +975,28 @@ &uart5 {
 	status = "okay";
 };
 
+&ufs_mem_hc {
+	reset-gpios = <&tlmm 175 GPIO_ACTIVE_LOW>;
+	vcc-supply = <&vreg_l7b_2p96>;
+	vcc-max-microamp = <800000>;
+	vccq-supply = <&vreg_l9b_1p2>;
+	vccq-max-microamp = <900000>;
+	vccq2-supply = <&vreg_l9b_1p2>;
+	vccq2-max-microamp = <1300000>;
+
+	/* Gear-4 Rate-B is unstable due to board and UFS module design limitations */
+	limit-gear-rate = "rate-a";
+
+	status = "okay";
+};
+
+&ufs_mem_phy {
+	vdda-phy-supply = <&vreg_l10c_0p88>;
+	vdda-pll-supply = <&vreg_l6b_1p2>;
+
+	status = "okay";
+};
+
 &usb_2 {
 	dr_mode = "host";
 

-- 
2.56.1

