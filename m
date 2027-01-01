Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798830517;
	b=dgO2k06W5A4HTO6x8GEkE/kcJYR8PpJhjSu+OgOMk9X4JFeiObYYOokcopX7DtuV/CSu
	 wp/gN3GcLVBvETPElniILj1s3vIfhLJpyGRWl49xL0yVbzLDtwaYDmLq3TuSsIovuj7PM
	 0MMT3FaxlgPR+wz0vGxzjwFD+edQjDYKOg0MnXtFjYIHcXBHUkchCTucaZcuNxprfDz0f
	 eqoz6SQaE8Z+rxZvPQdNJ+OkkI7x0dBcW9lVvixiODExlcCZBZz2HpGxWxU3x6IGzxjIg
	 o+qoGV6rnciLUAPeF7D1hBgoL+9p20qhkCgKtmDlUmG/0jeaulZa3UwQd675pbhoKnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798830517;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=B42tFYa3xQdR+a5JiTBShbvEYyEIM5Jh3sGfxIV18DY=;
	b=jNLO5ZbW1s3o079rBHRmPGoIMP1XSEjA4cD+2px04G1bHLvSxMZADE+lVMWu9VfDsb/z
	 h+EWti6ZDOlPgeTgwQOYXSCxPNEKwKooMToIo/CDBfLlY5xGgNG5wPgQJMRlh60oLpKuI
	 Ir+uoEJMyoOIopUMHHN9Wm13NpfEot6mE4UUQEUa4dHxSJhgj3d8yaTjGYmhDT/A77TH3
	 v25b3CdaQ+sVVLY2AT1kmZQJFmt/uCzCuG71ewkBLkUFO2XJTDhg303DfK/Cfs+7PM9/L
	 7nDNbwNfnbbypmFwBcufHY4nTyVzWPL39ngEmzJTQ71Alwgfjbp45tDtcXY8+y5XjmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CEBfxir6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asCGlVJL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 004DF606A31F
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 19:08:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 004DF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CEBfxir6;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asCGlVJL
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 701IjwUe478826
	for <devicetree@vger.kernel.org>; Fri, 1 Jan 2027 19:08:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=B42tFYa3xQdR+a5JiTBShb
	vEYyEIM5Jh3sGfxIV18DY=; b=CEBfxir6odLosVojzH5hpUOpB4nGpUE9mLVcX6
	SH49GAby2lEFURdQPx7muWQoEaXwaKYTOii6/+Dekf+paNn45F0QA5e/vCzdVkKc
	ZA/W1S/Q9DcbOonmIhVjd504apbm3Y2IwCnSrM4XrEgYmgc/+D0/dJqa4E8sN6DS
	AhNHTwxdekUtGBjag76W0Qs7EcFCi/qf4IlEPpav+E9Z2+i4uM1HvVXIDaOyjNWX
	2C0ylB2aTsCRS2NQexXS8BEJBrq6BF3mBHaFhbrYDreITNbl4eMuMYiVKP0eiapG
	CHAdGvOVtJhmT+gFE+42sT1JqpNRyCddp7BYHVUPKEaie3hQ==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7gv8gu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 01 Jan 2027 19:08:30 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b7ebe3b548so94665907b3.3
        for <devicetree@vger.kernel.org>; Fri, 01 Jan 2027 11:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798830509; x=1799435309; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=B42tFYa3xQdR+a5JiTBShbvEYyEIM5Jh3sGfxIV18DY=;
        b=asCGlVJLu60ZFCXoez89ZDPm1VARJYvp2zGhsc8IUM5zUSdaYKaMzdOA87e2xRuFdn
         dlVpgGkDh0A7qq4OaAeFfwM28dUDvM5HxP9kiwI/Xy3zssByYMTLqvj1XQ4lf4BtnBlz
         PEyc/nTuRe1d72ZMOkKzVunuiQvG4IfygqFAxSUbHkhl4Y6jgUcNmpg12LZf06JB8Gzn
         GWKwracN0ixNmsqKsuZmUMFEMbG16iM48J39A1ZbC1YHf1MC3d+Yme5ci3WbvM+JrDNY
         owyqED15LLrKGmvHNYF9qzHG0T8z+bNGZbl1pfZ1NSLfZs9KqFYinC7/Yy+n3tWFRrKv
         BAUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798830509; x=1799435309;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=B42tFYa3xQdR+a5JiTBShbvEYyEIM5Jh3sGfxIV18DY=;
        b=d0DsnIvZM/s39lHC9ERTIiIXFr4GcSwksxJAeeHfiWcWE0Gy2uaoa40TceUqVJE/LN
         4Bij9oAnouTHdYzOeBMTcO53gdT8q60sknQawHIw5VL0jv64mShzmyOlQS3C57pvN9IX
         DMqLZO28+JLNYnt6Fwj2TEk3Vkg7bWl5wqymo74qWIzzTSTzSstwLKus2JYbVZ3lw/CR
         hHaZaBUuH+Bt9/2I4rgSzFFTDhfijy/B+kx2QSDwunDLj2+NJdJWY/Z8QXP+aUyGXZq+
         wIC/1itBFd+Kv6HpLU/Jj+M6N+5vZpbTA1/NLdu2akQlIh5IgMcgfqWN4N78NBq2mttl
         XVbg==
X-Forwarded-Encrypted: i=1; AL+hErHEx/uIfrhuWr3nEIEqajNn7r6JN0KNy30S0HztQVyYmxa7L+hHWwwKEQZxR824ldrps+Dt4FsdIhmS@vger.kernel.org
X-Gm-Message-State: AB4q+uFslr3KTXDx1UGFAeuPap2jowNYuKbxtgtfHMRcmsUEEN/0ZDgV
	WNU8YsBw/z/jkc/FbL6A4xdHTDSfaRddnSFOWZn8a0pQtF4e9ekmj1I4IFKteXHOcsAE6tVbBtm
	QShu6+DeioX/RgFgJ0yySsnu1YNJZpZvgmL/R+Q6TBKfADynVdN9X/JiCN4DS3jX4
X-Gm-Gg: AZFdTZcbMeQh/IHTpvm7nX5qC8OeOKOImFtyzso0FhH408ZX1b//9Quh1FUhi5L23GH
	D4v7vlyUxze8foBcyf0Uunfr2ESSxt1y5fDsg6lX+FhY4necfw4Gg/u2MPDus+hvHogIOClDtX1
	xX2xk5v5PQPmJyrnDLJKzEIzC0tP9vv2GJoJleD2fGNt0ND9nXDvl9NEhPbeu1zuhIi51Lzzu3e
	3kVXlvoF+HghyN3QZIvuF5GTt40CTHHREwouYQD3bU9hJfNvl93SVJOKgw5YTZRh6thnXeZRZr3
	ngmZToBvdJoJRXjGR3gmZsiUkqoTRBSNgPCQAszDoRKLbNV6Sk6bXQZMcOXSpET7ydDkWfL4zKz
	NvfNkniMkHlo4pkzgjuR++4zP9IyGu+qGjiUtnJYwVSqZmsrwZbXHwdBv7/m1sWLArnxOmxxRt1
	WmkRcayCWgNTrQ8svsWlvpg6LGoJ/ohbTfhDOlPLJZUOC8j+lrf7l359xivA==
X-Received: by 2002:a05:690c:ec9:b0:8b9:25e5:250f with SMTP id 00721157ae682-8b925e53681mr84650477b3.21.1798830509071;
        Fri, 01 Jan 2027 11:08:29 -0800 (PST)
X-Received: by 2002:a05:690c:ec9:b0:8b9:25e5:250f with SMTP id 00721157ae682-8b925e53681mr84650367b3.21.1798830508558;
        Fri, 01 Jan 2027 11:08:28 -0800 (PST)
Received: from [100.117.202.52] (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b92603ade3sm128589887b3.14.2027.01.01.11.08.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:08:28 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
Date: Fri, 01 Jan 2027 14:08:23 -0500
Subject: [PATCH] arm64: dts: qcom: monaco: reserve the hypervisor memory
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
Message-Id: <20270101-b4-monaco-hyp-mem-v1-1-ff4b6c16b726@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrDIBBFrxJm3QE1hpZepXShk0m0oAZNSkrI3
 avt8j3+fwcUzp4L3LsDMr998SlWkJcOyJk4M/qxMiihrkIKiVZjSNFQQvdZMHBATX0/aGFuahq
 h/pbMk99/zcfzz2WzL6a1hdrCmsJos4nkmoq8r9gcnOcXFNC0x5EAAAA=
X-Change-ID: 20270101-b4-monaco-hyp-mem-4c33540a82fd
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>
Cc: Ninad Naik <ninad.naik@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Tyler Baker <tyler.baker@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDA3NiBTYWx0ZWRfX4ZwXz8IKWX16
 YzW9V9XAj2cTZDtUA43I+Zzb8e6uADA7tK0p+aKAiPhMBjjSOI9Z/CDzewuNF2Rws2hezYi/iT1
 nl0Ni3KaoKeA/frtm2L1ZhQEBVGD/VA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDA3NiBTYWx0ZWRfX+Yynw2AYrD3f
 gMm9JSIkxj1P5DpAxjtNjvzysGjRqfyiekC+v/JsLt4cqwaWACSon1nVmKmWzArwvMqOrymIkze
 bC+P9IMHVatrFoamDyn/YsJHCItdaVu1NzryNvkj/nlmN/QSLxFGxNcwLvewJYEB4s7XpxNgOHd
 +3+di0BUkvRbB1DPk9BK6WxLIafCKseHlw3y4UOVaFQfoUza4w1P0XpLqglppLVuy+lT8HMllfU
 OrJ/X5xOipbMDDNHh7F6NPb5AimrlZXqNpHCJoRvDAR2VMkJ1/5PE4mNuY/I5cpC8culf71Eaxz
 M9alAI0xbxohrPhYRsoxQfL/9W7JrBOgZ+30ft9b4N9uWZMkxFpPlaT1q9kZVF4cOJX5DHaUipb
 RYwj4957EE56Z6oXY2JF7e/qy1G72LXTEVZGySQkQ4L099W2KJGwuleXkt7FuwqgknIPkkLhRp6
 AXKsoZLrAMr1dryOrWQ==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b37f9ae cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=6jbKIeu7AAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8w7ypz4DzbthxicYZgkA:9
 a=QEXdDO2ut3YA:10 a=kA6IBgd4cpdPkAWqgNAz:22 a=-0VUF4iAjVmhXKmeMUOz:22
 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: Ieqth7Y8Q6wLLRWewYGwKEBhx0Zn3msG
X-Proofpoint-ORIG-GUID: Ieqth7Y8Q6wLLRWewYGwKEBhx0Zn3msG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2027-01-01_05,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2701010076

The stock firmware runs the Gunyah hypervisor in 6 MiB at 0x90000000.
U-Boot does not mark that memory as reserved, so Linux uses it as RAM
and the VENTUNO Q goes silent after the EFI stub. Reserve it as no-map.

I mostly test with open firmware and found this after recently adding
checks for the downstream firmware.

Fixes: 7be190e4bdd2 ("arm64: dts: qcom: add QCS8300 platform")
Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
---
On the stock firmware with upstream U-Boot, the VENTUNO Q never gets to
a login without this patch [1]. With it, the board boots fine every time
[2]. I also tried it with the stock UEFI and with open firmware (TF-A,
OP-TEE, U-Boot), and both still boot.

The Monaco GearVM series [3] adds the same region with the same label in
monaco-gearvm.dtsi. Whichever lands second has to drop its copy.

[1] https://lava.infra.foundries.io/scheduler/job/778358#L920
[2] https://lava.infra.foundries.io/scheduler/job/778359#L3538
[3] https://lore.kernel.org/all/20261216-monaco-gearvm-dts-v1-6-39a5230075c0@oss.qualcomm.com/

This patch was prepared with help from an AI coding assistant (Claude).
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc..ce3c99302 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -735,6 +735,11 @@ sail_ss_mem: sail-ss-region@80000000 {
 			no-map;
 		};
 
+		hyp_mem: hyp-region@90000000 {
+			reg = <0x0 0x90000000 0x0 0x600000>;
+			no-map;
+		};
+
 		aop_image_mem: aop-image-region@90800000 {
 			reg = <0x0 0x90800000 0x0 0x60000>;
 			no-map;

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20270101-b4-monaco-hyp-mem-4c33540a82fd

Best regards,
--  
Tyler Baker <tyler.baker@oss.qualcomm.com>

