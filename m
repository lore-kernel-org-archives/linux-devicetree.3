Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999449;
	b=P+EYJ0cj08Hns5vRhKKgEZkXNBNFsGzq3WZz4dMdYDoSV7CRp+DZ8s2qEi7hDNWEpcux
	 5Szq4VRnAwDEwg50ZVQGqfNx2XOZNlhG7LYJT5kgI7+EPBCR1oXwfbt103klvPdxFB42H
	 +4cFWx2nU+q4AurIFulvt2WwtfIFZLIs3jNi0NFfIA/shZAQKRjK+w39SjturwBu/FMbO
	 J7MSkeKhR2zBjOAJv6oct+axnCUz0WH1ueVd6buJgjIQ+bVgLyq91WKg3JB2Gh0LBpKYP
	 cMsJaazr7bXIwidSoaPz4ghHTsS6jP9mf7B4sHEmXZOmMVNXOgt7s8aY69xRcFqigMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999449;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/P14hVH6iouIu0uTax6dzX1PN8FZcRL6TcfO+xsGwkE=;
	b=yeGmexWs36NuhnTpqihxrYeCc+gCzyXjo2k4DdmBjnt59YhCSfLz+hEaKiOiB3PN/Wr1
	 mBI3sXJTm4KTFxo8B1GxqaLSig3y3L7PAbQbnhzgt0Z78wBGWHp9jQ5q+VVSCsRkZIoDq
	 iPgnQNPkvkaACbDwJWlO8JIFIxl7NfVMfPBm1wNZg1xBFolEs8KWSdhJPts628lac0dT2
	 IbXjL4aEwORcNZD0cerZEYeRYxiqQC+eFcp0O9r4mhwy3pMV30s5KMxu3qQzrDyRfdu/q
	 nmcIGk5G7FXrTE8KNlns4RQq+MJ6jh3Ksn9I579iV6qasa3plG4Ufu7JWKqJpl/o8Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JLz4A+pw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGDh9Pxt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92513606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92513606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JLz4A+pw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fGDh9Pxt
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p8uQ1473736
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:30:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/P14hVH6iouIu0uTax6dzX
	1PN8FZcRL6TcfO+xsGwkE=; b=JLz4A+pwqCP9iUarEO9VVXCUmHFte6vKGjAPR6
	MBac+bwGhsGR50MfByUsaLJtoTa19tFO+De8SR6elgA7pn1AX9nMOMNyfDZ+liSm
	sg9E58bo3yg94/YeYs5ayQU+1twOrGHn9HhX3cG9nWwpDRphVl7yaMebUa+frsxV
	JLnkZdx8e9GXIWRyxE551nlEkmu0EpZooXrh/tOuEkvgIlqDv1UVdxD3shxUUCKf
	I4OCUClsTh7QUORCoQWW8nn/eT7BPRVr8lyOkyNGlvmpu3oEh8NYJDslDwsFMfc8
	ghdm3PAawBn8tABR5vqGcg+pcjy271ZmUg9wma+OkPpfosRA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1mc7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:30:47 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e411381aeso14487951cf.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:30:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999447; x=1797604247; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/P14hVH6iouIu0uTax6dzX1PN8FZcRL6TcfO+xsGwkE=;
        b=fGDh9PxtCEQNFuKLIrjczY2itAC/L597x3bc9WGcGQ4Cy94vwd9D0MhxXtrubm0z1a
         WgGTDDLfjMx2eccNnab67y0L9ocUprJ24DaTOsAiV4WDyVwe7/C1jDuxz8Rv3mUnFCzL
         CX9Zm1XPjpN9Si7l0HQJmhQ6Yf+elNVSCYeIumdFXt2y/kqkwN1gPDLMsPMTsnbbcuYM
         0Iw72LqynOMeVd3z+OJg0AEVH3xv50Qj0icOmGyBehsvQg+gxLSZ8VEGFEcQ5jdJ+cmD
         yWwTJM3rNHso77qcknUIyU1RGpSm+PpmSbLnRZ6ojGKkE2VdyQtIrSuOKs9TsX+7CBwx
         K4Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999447; x=1797604247;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/P14hVH6iouIu0uTax6dzX1PN8FZcRL6TcfO+xsGwkE=;
        b=Gr8sEFv3K5HjpezdmHUl0k6kH6HnOZtxreGplukmap1FfJEAH9He01EgAgMYKiNmwG
         5mWooRXi2xR3CLyrtsFw50CtVRUCgf2GpVdJRlDQ2YAEzh4vNQCexPjKwHK+3k0eW1t4
         CYINPrH4mE4/imbSxWss8yf0AkWqM3aO0IhA7hQ+sKvwNxyjqBhwvEQ9rPIGH0oxgPG9
         CHs1HGCwSi0M5WnhY4aXfnTvnwruy7sPCtXSY2WNUeUsPxvmpbLyyk92fDRnVmUhwP5d
         KTHVkMeL2GtzswYxSQeDwhdcgm0EvAgXlPKC/P82M5qSSM3NwDjPgsQUq3SvQH/VOdFJ
         Z1yQ==
X-Forwarded-Encrypted: i=1; AL+hErE4FE9tTuGUrv0dx5yN1WS0qKbXdiaiEw000TBURvmqqggqYOW0RK/zknC7jGo7GuzFBgdH/c9fXkzk@vger.kernel.org
X-Gm-Message-State: APuU4Z9reC92PTssrabOuYUsAtp3TgainS0V87CXUNCRTmSvyzvNE0eF
	7etAc6l4QNgM6XoovcJZb6QLRciMFY1Xc2ikA0+LSJILRjv0UL3OhpnGNQWV9x/irTb+7s48Pd2
	r0n9mVZ7DzkDPrGn00i8O77pUH+bip61QHPCh2ugQOLtoBFP687gY/Wrw4nCJ77VI
X-Gm-Gg: AZFdTZeNhqEN9GAiR9avld1d+blLCoskgeTmXYI6ON1miB3P46L17ZHeGWPNTLv5uzh
	rJhMdZUCI0Oj/4Wewjv7lB39kWypxhbPcxcWTJCAII4pVB2XUZaM+thxhH3eVi3iEvbJHWZXVr0
	ICcMXyg1bBisIBIfTNDNDtHaoWh7M0ZJvZg4up3ht1naqyltdF8sIfnq1ca5X/o74gFci/SHnnv
	pA/VCsh09VwE5MIfRwAwbmpOAjtDacm3LsA9X7jclPTWGJX3+qD0CiHXgyh+tOjur/ns/gs+wBo
	tWMzVysGjKOnOAvipejmco+JuLoWuE6sCAzHzDvYvvjXdfn2pw2DxT53/j5G9JM+NXpeegp0hms
	dBojav6q7ZSDZcw+CckPE3xDuzNlCDppwAO7bb9D6euj39fEvb+ceIIKTsNlpb/+D3+5xvYEcIb
	KXmUx0zLoUrrmLli7Ib4DMkq1kqxb2NaDuojvn+BZZYIyjjdHqLPDWQMBTGi1Vmxk+0p1lBCpsz
	A==
X-Received: by 2002:a05:622a:450:b0:55c:9c77:deab with SMTP id d75a77b69052e-55e99184127mr46669601cf.75.1796999446595;
        Fri, 11 Dec 2026 06:30:46 -0800 (PST)
X-Received: by 2002:a05:622a:450:b0:55c:9c77:deab with SMTP id d75a77b69052e-55e99184127mr46668911cf.75.1796999445997;
        Fri, 11 Dec 2026 06:30:45 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28aef2adsm35676285e9.4.2026.12.11.06.30.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:30:45 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:30:42 +0100
Subject: [PATCH] dt-bindings: interconnect: qcom,bwmon: document the Seca
 CPU BWMON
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
Message-Id: <20261211-seca-bwmon-v1-1-e9e55c837148@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIABEJHGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3eLU5ETdpPLc/DxdsyRTUwuTtGRjAzNTJaCGgqLUtMwKsGHRsbW
 1ABbr/3lcAAAA
X-Change-ID: 20261211-seca-bwmon-6b5584fc3065
To: Krzysztof Kozlowski <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1176;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=QC1IDjpKQiDWIHB2IuYMSIr7LEN1qBs6IiEGgHHyk9M=;
 b=kA0DAAoBBZ0uy/82hMMByyZiAGscCRTIvV6qfq3AOxAlN7YvAwsREKYnCxynfx1fNE8gQ7D8f
 IkCMwQAAQoAHRYhBJHlEy3ltUYde6Jl/AWdLsv/NoTDBQJrHAkUAAoJEAWdLsv/NoTD7WQP/00s
 8aUTiWg7rDurA/b4Jgu8+v1t+BmBd61wjChqNevmAwh94n28zlV/jFWLxIhX7sqEe75ymeT02NC
 3WCEDSMRVoWYZXuxUFPtN43ci5z3Ei1I0Fu0K2UHeTCRWQpfnJZi/x6i02kOlWaAYxtmzjEo64w
 lkdwGFd1m7qNmadQdKcGMvq57uR81JK+Swsx9zK4QZmSla2B0DRVUKUB72Svg2wDLwk915gl1/e
 UcH9WCYVXAlFyOvPy1e8ovWYs6g/29VjTd65R1uiSmZyMSw1+vHPCqFwfx73OCWAQD/uqRyeWn2
 IoQzfHgaakhit7lDNPNnJL9mgaZcuY27j+L7ok3aDfgktT+vRJsSk28icjEhEZLLV/jrimftWzE
 r3jzVrzhgGFEFx9Z41h0I4BbkyxacYY/Hadhf3B0iDGnVpFy/O/nkgz3ePGJmiGSXZOiMzDT0Wt
 ZvkhBES8oiMhBsFpTYf9ojlWhsSphKw1l2QIGynuQZIp0bZxMAGqqdRXvmTguFvpksaHavXyv8z
 DzJQ7avMOZlRT+ZvA7LbOK/5ue9C912LnMVDjP41/KSJUZt8LkpY48X4hUHbE4KsgyHAn1RqVO9
 wXLBr7sN6FfwvqC/GRU1liPd5W0zMWLQNcrI2P/VMnoN+a4CLc9MX1LxDlJKDHW1qsqmHw8i5PN
 ZD47s
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX87DmFco0DR2N
 ygY9BzZXMKtv6y2jhTaNRJssmfBaYs7Qv7h6+3fJpVG/EGnPi7G11LFfi9ti4OZhhoNoHJ3ZaDs
 3Jx/rLZwAgWz6Ety6Kxn0EAxd5Pa6oo=
X-Proofpoint-ORIG-GUID: 0RMgu9fQ_GVOYZRlMgw6vkS6jGFzu8x5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXwSXnMoXdy98V
 offCGQ5kJ7QP0m0wqkQgvmB6kUxBorTwBVsmkqogBze1BccsVX3J7NLK/yguAtF1uWUKs2x3Ouh
 6jI3J5zscvwHn2vO9mwcJ/Ji9enRAe0jmXvCVEyXjWeQWUcebTaH0f29phVAjI+sE2lFjC3Deo0
 vBdeHzgOkbZDlDl4f8fcOLKv5B6k58ENLlHI6vLXfWCcfCRUcoEvA1mHmDcm6mdFQfNfY301ONg
 EEWUGpSsNYtdrjGC5afQSKc1hOUPD1R04E51eKnkAOu7Wwj2qHl7nQ9CvatkTSDEfrSlO2N7OB6
 EwlzwBaT7tvrqyJ8/mQ3Bp7AyWd1CSIHslxnLI0UvRllYzSsOEyIssGOfcI7gde8Wrusb4/n9aC
 wqEtMyHvm8gBlWvJ90MYsb0QvJFeZuLTYbt7xFy3teYIo69hNt0V/2NKNIkCFIHuh6YJK/ParM6
 1O1cb6+2rXWbqXm8Q4w==
X-Proofpoint-GUID: 0RMgu9fQ_GVOYZRlMgw6vkS6jGFzu8x5
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c0917 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=X6u8s3rrPnHVKCwmt2YA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

Document the CPU bandwidth monitors on the Qualcomm Seca platform.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
index 0f7f512fd66debeff999daae9ae20af571c24e5d..7b1409828039bf7131702864c20672102447366d 100644
--- a/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
+++ b/Documentation/devicetree/bindings/interconnect/qcom,msm8998-bwmon.yaml
@@ -38,6 +38,7 @@ properties:
               - qcom,sc7180-cpu-bwmon
               - qcom,sc7280-cpu-bwmon
               - qcom,sc8280xp-cpu-bwmon
+              - qcom,seca-cpu-bwmon
               - qcom,sdm845-cpu-bwmon
               - qcom,sm6115-cpu-bwmon
               - qcom,sm6350-llcc-bwmon

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-seca-bwmon-6b5584fc3065

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

