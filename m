Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343180;
	b=2qjiq5TABagweFlCzTySYUdOfPTkoU8DhNd3w+SZhWQ2hd9IYRkGA4N32b3XC9uc2G7n
	 Kjo0gKjQnxaDd8dqOsoU6NXnwelOzyjgyC+zxwCGweG4R6e8PozQIBQPxAq0g0aRyWt9s
	 fpHfd0HUxYDB4YW+skz3AM15ADPmflraWtHbC/pNiV86KrPbDB1ulYILDtomv01jdl2Iv
	 rfNJ3XeBRjz9SvRy244c8BzBPwCic5zXAfbRYbphFMDmJY7uxq6GlwH7VaX7eKgmEkqV4
	 aLHg+RH4PchQWssL1FD4+oDy24tbLptwPAK6p4TP0t/c8IHg1XLObZ1b5e3BGWntY/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=;
	b=fZiBtcXSCFxUJOabbGzovEGWt3E/vM/9HcFIyHErFdZ1iL++x55T0JIDrHUGX8wRIdes
	 3CehJVckpPUa6AA0aQo6lhEGPt33F3oOfaeQ9xs/++rP1qklNMGlqVWaNRznA3BP/aD9I
	 JEAFBXdwqWvpup0T5aUe3AHFHsULsHBZCIaMEQzpyb/gb6Plg8TZg6pFiAknuSZu0gg9G
	 R1RpINXhkXAcoK1DnRpL+YNSns89ezikETjxlVP/RinzvjyAx8suKWmhwHnntSnOaAVlZ
	 MKWbaWLxZYCJGKrG0OqKQtyuzsHwIekxAS6Ya3TQ7YgPc22JeqZlitXRyQXtb3clNTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FeATOMv0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTyQ3+kd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C47606A338
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3C47606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FeATOMv0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTyQ3+kd
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Wx3866883
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:59:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=; b=FeATOMv0Ryz23/Qh
	RtKmchyBRAMUDX68E/deulG2/4mvnhKQZFKjPVOo8/q+6KbnDaTa2xW1RV2hegeT
	CjGRg6Wigozovv8AOBQ34VcMVIoEzX347YVgDpu2z90ZGfajXQQSgsjged4EeIK1
	MVaTpCwlDWvfIQD6NzZMrZsT/BOS9H7J3hB/hSyk7JZqbE/u0SyWbCs3rLYX5ZaB
	xKQAO3XXDsGpbCmYvCecl1ajvd2fX5X2oyfsoQKQNJ9N1FF8sGBmfAUzewGCfOls
	K43mU9LpDg6QO68M22Olpfc24RPFVkX6kaBKOUOwAPvQWjTK3LyVjIWYu8JVicQ2
	vBTh+g==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a622-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:59:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso845646a91.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343179; x=1797947979; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=;
        b=KTyQ3+kdyvV329ynahUBUhiCFQ6kPRj2D/vs3DFJgl+BLTUfR6KBbQbD8CsR61oZ+7
         q9gvanYg2ZDwSZPgqgg2rGugy8vwWPHl6YpJaCHxnZtyIsSEQ7d3KuFtPh7XCFZdkkx/
         ciGu6B5d5PIO9NUOEbk/OxWTxqz5lYQnITqyJF8npiPK5ZA/G42wePwW9WQvxSzKgr0I
         EY4GRlL4VUJtL4M9Fj2keWFuE4HTKTYuSbYTJH+22pwRe9UlnPbpsziFde8f7Ees6VBL
         wrBnd+NMsTw1iX71pRZ/quGAdr3PZ6IfYpVTVa1q9zct8pO//iGjPIAI/sQAeBKy/I6H
         B5Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343179; x=1797947979;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x0Ae4CQ4CkPCXnqMZYGsMzSF4r3v8wEuZlXZnDJP2Mw=;
        b=LZrB2O0uuS1HBocsB/IA3q4EjV0+PvQVxCZooyuKo4V2FNsOeb8xhHN8tzFm1PFX4O
         7VlE7b+Tbh2fSqdpLP7QGtHVHvjv7YXaDWQIucC0s7hYs3tyDRO558w+26jaBvAk1lON
         o+U3NOt9lFrwaexr1u8lglVFkEGCNpWZ2lMtIEngXnw0HqvrBDRQKPWQOmj0mU/8/riN
         yz3dttCY9DTj8hz0pa8LL28+kcWjT3FMuZIVT/e6YQwQ/PWSceiLgHIM9uhE/phL6sjX
         FGvND9Ryr44UYoCsNT13O5lXCTfRIjaKhyt7WIX5DFtu9gJI/Df00W1uONTCZxXOxTeI
         NHOw==
X-Forwarded-Encrypted: i=1; AL+hErFb08ARVwW+Slz4Nllpzr03u7hfShZjrir5D1ONRc8eE0dIGz32oyaJgCpjetYuS6fayO3JZJG+yIB8@vger.kernel.org
X-Gm-Message-State: AB4q+uGJ1Zv5SPM04ZGAa/4zCxvs9aCJmoa/CAy5OJJ0utBFdfn4aFD0
	QeV/noFCCPhM6Ny6slwH5NYj1hmQomZ+YlnYNwv68BX+aDUilycXBJ7XRzIsrllcdE3G3XZU9fc
	cZkFpyc4LZYLab6d1Dq0KOBCb5oT0KJZDL2wsZBvdl0Onun7cfdYh5rLbfEaei/pe
X-Gm-Gg: AZFdTZdwzpf8ELruPrBWZwRrLQG7vEt6aFxTpYwVZFAxa1rBSjIesI5XahH9QJkCoI8
	1UhxyttBe2e/aY/TqGpM6om1wCXSU7asSoLuoDXLEv4O//0ZYEZrGzxtoGxlciLORqG1BFfJafM
	9ES1u2PP/Am6STfTL1px9x6cLjVLCNUL9Y+gqxelV748+6IIsU4xJ2Zz2kyjB5hS/dajdfUuZRu
	gzelDukxnesvOuUrnyrVlgXPlEfV+1qQtVjhrvMOJ9843LSnGk3b5ALMPHHswaZl0fgxT1OyAU4
	Yh3CBbb62QKxGlSYub4PI6u7k4mqXsqulkb1XX7MDSBnFdhqtvL81jkVrKtvrlqmuEsrvki9tNP
	6GPPIf1WJkML1r6meHQAuhMY4FeuvMc8qILsg6w/tBfUaE8KpjWo51OQc3KdHepQ4xSBtJDgVZ3
	k/hyF4GOGWoHK9
X-Received: by 2002:a17:90b:588e:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b93135c469mr2257809a91.13.1797343178352;
        Tue, 15 Dec 2026 05:59:38 -0800 (PST)
X-Received: by 2002:a17:90b:588e:b0:3b8:adae:ba7e with SMTP id 98e67ed59e1d1-3b93135c469mr2257785a91.13.1797343177859;
        Tue, 15 Dec 2026 05:59:37 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:37 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:47 +0530
Subject: [PATCH v7 6/7] dt-bindings: mfd: pm8008: Make interrupts optional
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
Message-Id: <20261215-pm8010_i2c_support-v7-6-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=1998;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=G40CYH4iwYEaCUmAXHMmWkArngNvqEg5cK1OR+l6N70=;
 b=nRp7qiqBhgJHxsqcVul/Egvpc0HKrhc5/Q31h7LBjMFugNkLgJSXkyi/GYzGiUs2Zvawqyd5Q
 B+0iY6NKfCrA7OTZjtkPH7A1Nt8npSRFokgyJ6HD0C9H4m3bZHNgXkq
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX7rBWtmwue/24
 ePntp8VN/z4Mdhzpbzf6FEMFPFO9wwepDog0aAlRKF6ifmMClOyLHfq+e3CNY3L2U4jHeN0Pc6W
 G/hWilGw5ejcAlr/i787Wy+C/oGXsnkyPvqotjRrOWk4KfbUBvsSaxBnMdP+LS4dYQHHf1hAQwO
 sTEAwhScXEPsWKY10rHMZpZ+lB/A+DE2c+Y0LrtJ5/ZBhnergqQJzmebZEwAh2wu0uTaEyVAdHO
 VYLq3iyBGeR/tOSjPig+6PjAJOnDXHQs85bnwp1rIUl/+A45qLAfIhXN+DYHlxyZmYY8zZ0GJVZ
 +cNBg5lUE6BxMteZjhf9SpM1bXnxDfYDD5+NaO9spAnrxB+bG4Ft4YhRPZNK/IOgJ/ZmD0CGxKa
 COal5+cV+DT22VdQwqzZHAIr8uz3n0IhLBE0VQhTHCKG1hUUHsXDJSCnmo5bRdIfDSlCazHBVTF
 F5r97pqQBGihSCjWMvQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2147cb cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Su-V-MYFMjrvs2extU4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXyD8vTflBNNfN
 FdBrRXNsYMM3oKtSD49FAB8z74uUWzsclHL/FPsYkBq7drxqvkX+kfYlVsFogKtyQCfM7Pk5XUx
 VbbgDvKuzpsRnJSBqsAkDan3492Lgbg=
X-Proofpoint-ORIG-GUID: crpvA7G2_HCLBG3TX56GIOeCnp-yOU85
X-Proofpoint-GUID: crpvA7G2_HCLBG3TX56GIOeCnp-yOU85
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Some designs integrate the PMIC with the interrupt pin left
unconnected, deliberately. That of course compromises some
functionality, but the core function of programming the voltage
regulators remains there.

Use an allOf: if/then/else to keep interrupt-controller and the
interrupt-cells count tied together while allowing interrupts to be
described with either the 'interrupts' or 'interrupts-extended'
property, matching the existing in-tree qcom,pm8008 users.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 19db1cec4621..8ea3534890e1 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -113,7 +113,6 @@ properties:
 required:
   - compatible
   - reg
-  - interrupts
   - vdd-l1-l2-supply
   - vdd-l3-l4-supply
   - vdd-l5-supply
@@ -122,8 +121,6 @@ required:
   - gpio-controller
   - "#gpio-cells"
   - gpio-ranges
-  - interrupt-controller
-  - "#interrupt-cells"
   - "#thermal-sensor-cells"
 
 allOf:
@@ -141,6 +138,21 @@ allOf:
                 regulator-allowed-modes: false
                 regulator-initial-mode: false
 
+  - if:
+      required:
+        - interrupt-controller
+    then:
+      required:
+        - "#interrupt-cells"
+      oneOf:
+        - required:
+            - interrupts
+        - required:
+            - interrupts-extended
+    else:
+      properties:
+        interrupts: false
+
 additionalProperties: false
 
 examples:

-- 
2.43.0

