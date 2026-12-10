Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918775;
	b=gaQVBEVj11WlHWF6iFeOoGELlF+plTXIjj8PM++gEhFXcx32WugszlhHOFx/1FC/wdTf
	 1F+Q41Pho1nhF2EPq5Z4hI6+i8Ja741fef2R/BeFVHzBTIBO/rovEJR0a5BjYHKa+Bpb4
	 hPlD4PTEjR1Gns6sd5UJ+KiyR+0OPhSuh9DX5Vcl4lVs4yTeXEYrD70pFvcX/2AucT811
	 8SpLFwFuPejQyiZhYNHUHkNahliBOwqu/mraUHeVjJq6uFZ3am+5sjoLU903P4tetqmmV
	 /koFkOi1ZMggWhkYNEU6gspruY+RVHi8Wfmzxxa4hFY6K7oOYM5JuOByY9GB5HKakJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918775;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=e69Ppa9ww8nhl+i2NG6RnySegSZc6mTwbHpmeJdb2vY=;
	b=VfVbMx084MrWq3a8qzwkuaSRQ5+uV/A6ePWLzppp8UfGPq2Pj5GV5M9QH4x4LWfwYd/Q
	 KdUN3xB1s1H44+3enoRRYMSVFiixtcECl2rXEE1tX6Pt6AW8erccHOlfQJUMlg1ID8Qsx
	 iMBqa9XYz+dS9nVvXuVWpql5Xdvnh0e9uOf2v9S3LFNx1vF0Wj/IAPW/B1Xq5TUGTA9IH
	 fnyWUO0y+sna79ZsD5oDXbQlDavv1KeON2OOaOGlh26WamMC/KAKYQPDiMOTPWD7WNhBj
	 PKPc8v0pqFQR75/Tl9FIJ2LfzYRMkwu01hLAw+J9jyMOqkrQmLHDVosbzTHtI917xqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.129
Received: from smtpbguseast1.qq.com (smtpbguseast1.qq.com [54.204.34.129])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24964606A338;
	Thu, 10 Dec 2026 16:06:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24964606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip2t1796918737t02a56823
X-QQ-Originating-IP: 1udz6OltT/MWGN0UuOv+URHMzkSW9MkIB6b9NwvlXoo=
Received: from [192.168.30.244] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 00:05:35 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 6723373052771824454
EX-QQ-RecipientCnt: 14
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 00:05:14 +0800
Subject: [PATCH v2 08/10] arm64: dts: qcom: qcs6490-radxa-dragon-q6a:
 Correct GPIO_27 label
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
Message-Id: <20261211-dragon-q6a-feat-fixes-v2-8-213d08b9c7df@radxa.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=995; i=sophon@radxa.com;
 h=from:subject:message-id; bh=83/FPp5sBcEk0ow9LGcbWNJTuTLI+j+Ez8Em1Jq5YF0=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNlSZ3cpz/jzVXd/klpofH78/6tZb+bN/TolN8nmXxgn/
 wR/h4c6HaUsDGJcDLJiiiwK8Qxz2Stzrz0VK9WDmcPKBDKEgYtTACbSvJqR4TijqYpBrY38lfWX
 m/1unHpxmWEBf33Q2T8vRGRy1vw7xMLwP/xr16R5FRHxglv50n6vvLJR1qnQvsKsKTjJ/xDbNo5
 X3AA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: OJo/U4CJ+9g183FFLcGzHBET59nji17VXNC5SMy4zRXp59KA4wnBdRxH
	KktvntRNUAagRmeBFb8/lw7AscZLwh8c4CT69zuOAgkRR9JK9vyJDDtJiGsEH6iO6xI/rbW
	xC9A7C6FC2YGdnhOTX0crteRKd0qVadvN8elyNBQ+ePgbUtSniIg4I6NdcOI0JOOfQ0N7ZI
	r3eU7SAh3yoJzYENw+32xxEn9nW30ARpJ8Zwsds3P97tx76PgZAnI3PLxyLQ78pDNZYgZn1
	wO0pqfHNmtfOHr4FyQyy/KUpJKzqVnMlvNjToICvVHGHZ1BfaqB6Aikzd/qtuJpqlu//RX9
	Dc/jufU+Zcc5sQCtnm+m+tgWRjh84BfKrtbLMzBxTDZsq72hahmIx7HVRKww4MbnmUH32V7
	8YvvI+fOG7OOe6J0k2PHSC+YAuflFVQKCNJM7/esZw+NAFDc5b0lTfwI80YRfEcBX8xJ8Mz
	BewRq8YRwvDVCvyJCnxPx3MNac74Usbo0tb7JX/qdRMDjfev6HedJVQNuOkBOyybiGTcYR5
	2BNtdDzDhsWjAKA03bIOU8qHHHqMYOS3C8Y3KlfXDdiJ3nfHzJ8Ds/eGxje+Y50jVD3xcTn
	Y0lJed+efjD2ww/4xAXtgvC3IQ3pfqXQxUHOLQAlfVqHoZyDPIK8a3QPK3i7D6OfCKFENE8
	pSfBLkPd8f7jyTFlNDytT/dKNi1BBzIS3snh7RO9fETGm/u0H2bUpcIdBLH0GlHzvfPaFi8
	JTbgiP5yvo68/WLVFjzoPNHOoHOhWUyTr/R8LwUeHYxMgYZ7321UJsZ9+vWWWFqmRbfnAT7
	pq7XDFvYK64naVv9loKWwTrZN/bChU/7biK872/q7P985QH3I3KXHESPLsN+aDKWpDgYMWH
	kpJAG0nQvpAl3qr172/osAD+LWPn4mEHpJSL6QGrhvlp3cL44DtSwFdhIEro6CZWbVlGzmj
	8xvlLJzYn4jWVB0NgcThCXa+1mZW3xSUW2QepfYKV7CrCSQOAsjwoKu/MWP00KQP7njcS1/
	K9KEGyI56zw6zZibO23OyvQ4YftTyftrfC2fH1i860uchXysx/AK2jgvpEBbYaxtASjbinq
	GP/AjzVKWc1yVA7STzkNX4=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

From: Stephen Chen <stephen@radxa.com>

The label of GPIO_27 is wrong. Fix it.

Fixes: ef254b12ec60 ("arm64: dts: qcom: qcs6490: Introduce Radxa Dragon Q6A")
Signed-off-by: Stephen Chen <stephen@radxa.com>
Signed-off-by: Xilin Wu <sophon@radxa.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
index a31daac54c6a..2b7b1a5282a8 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-radxa-dragon-q6a.dts
@@ -920,7 +920,7 @@ &tlmm {
 		/* GPIO_20 ~ GPIO_23 */
 		"", "", "PIN_8", "PIN_10",
 		/* GPIO_24 ~ GPIO_27 */
-		"PIN_3", "PIN_5", "PIN_16", "PIN_27",
+		"PIN_3", "PIN_5", "PIN_16", "PIN_18",
 		/* GPIO_28 ~ GPIO_31 */
 		"PIN_31", "PIN_11", "PIN_32", "PIN_29",
 		/* GPIO_32 ~ GPIO_35 */

-- 
2.56.1

