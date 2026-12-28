Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464005;
	b=sFlPCwPK4bywOFt3RXPsW4JB76VdSwWwVWe/YEg3KQyruVbE9hsEaXlWqAUqf4si8vqh
	 8vu82AjoAyCjeb/3A/dQnsGua2VrRk1WxQdC3SobnP9YULUi46cOvauVZ7X3w27pz6++Z
	 blgntN4Rmfd6P97ra5p0EeQS40uRkI0RgnIVjyMvGkynULQ+c6S2LjX7Ui+nhFkjP/NVL
	 NdeAHYgrUNnBKGMyAik9Ic+YsOlsLml7GROzTH1GUe5bWhUsavJ1f7Gg+pAE8NKMi1XAH
	 lbboF8tqtLqCPxkAmsd23VWrsHgryPviVsbyW0crM3JOZZBZibAWMsEbv6ajLz6g6PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464005;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GwsBzxzL8u9LUXLbrU/UxnFDDlYOA1dUBaL4e3DeSNg=;
	b=rMWMSqkwgpgtvvCCsAfxnTME57lFjhwWZ3T8imZ/evZOmNr3/ja/4sZ20KHMskTvNHcK
	 rhqdCtzHK4Lyh6eGKKddygslpqFi8eb7z3jrfbkwyH3qPo4SbSwwoELFdO1l0Xo2Sg7Hp
	 3Bppqv2jkhRFxQsENKPhDtTwk2oFPMkdPMe6hjU8zwWaWxWZ/BkmLJH7qX9z+QZAlRFGi
	 9VpkU+ruSz0Zzd/i+C/TqmcmaaxSo6HKny/YaVrDsZFedUxX+iVOEnL4Lh/k/c0vlDB8h
	 ZfK4psd4ZIKbJAU+F7WazAuN2gb+bz3TwEDx3oHjKJyNfk7bk9+BrX1lm5SGeJehVoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ccS0PUHT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dgKJRX1P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702B4606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 702B4606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ccS0PUHT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dgKJRX1P
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBpgQj4127540
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:20:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GwsBzxzL8u9LUXLbrU/Uxn
	FDDlYOA1dUBaL4e3DeSNg=; b=ccS0PUHT6Vzihlbxk3/ycJmznuVNeUIEoLuNtY
	syvgcTfo0IWCvRpG9fdsfEk/2Pn4CjMSaTOSfUFZ3Bqi1VAedLznqWUOUZfhxr7z
	Ma9uJ05JbRJoAlxKf50O0FocQNxPjNo+4W/aS3Al24ZQWOLQT1PUoIDr0TGqqaWw
	CNIV3S5x9O8NOlaCgCVUJlO1ZcTVl6i9F5AQheeD09Kw+SzKoqTwLbRpqSokNBr9
	eWL22zLPl83m+JzofI3RuaHOfHccq0xhw/UvzRPM+cjvqc10i9iW/R5LsXKMZQjK
	JyQIWT3YKZPcg0Bbz+qeOrekYC2gFjjk46L2p/yYnC7F6xXg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juphn0c89-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:20:04 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95370f75e01so730685885a.3
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 05:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798464004; x=1799068804; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GwsBzxzL8u9LUXLbrU/UxnFDDlYOA1dUBaL4e3DeSNg=;
        b=dgKJRX1PsY7ofbsyKipktqKbFUrXZBCJ5LbXDtWDRQJ/KJha5ds3Yge3SiHzkqQea3
         SzHxN8ZiHhSTeB7Ce8+JR+woS2dDGmK3kG8mqoQ5R50u7erkNoM33P9EPNQksqhi6p0D
         N5uKVO0iSGxZrOfSRcrgYI9AodNC4+yazrlv2pRmbqaAkR013Ft/P9Bg7fdeTUTUWCE6
         GKM04bJ4wm6OTQiKLmPHwWnV49+fxxdHB6qk+KX36Kk2HT13QtNM1NjsAjVmjaEs44i9
         yeAFvzZZxxfxcOz1aETOABiG0DE4/Q2HZuLWVGuj6mbDQtCHAT+C+1aeag/hXHQ0BZS2
         pxlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798464004; x=1799068804;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GwsBzxzL8u9LUXLbrU/UxnFDDlYOA1dUBaL4e3DeSNg=;
        b=Gm78iRtcGcI5c3xoPtf2kIfa2z+FCMXw3HhtFC/0tVFUEi+gFWHjy7K1rCKeZt2D4a
         EYPQZSUPu4miPN/9dyj4HaknFmWNIC710ohy9cRUSwWX6E1hI8QH6o2oA1MwgnyD0FX7
         8+y8iZHoVjdgvxOJmJY/Bh6Wur871pgvtZCPDWVFftE0p6VCX7PPCaTA+PrwI/WSByfk
         WNQZxGFSASAW1vik9rTl/6ym9hugnYPlTDhlL2aQ39K2vUwEHnw6/UbKs4K+YcolkWsF
         wTBBxbMk6MtiXHYCxBd8Dogpcxm79inTstEGoCpLpKMfqJcquvi4ATRtjITO8R1dZNmk
         B5cA==
X-Forwarded-Encrypted: i=1; AL+hErE8H5pOjDZ2we6LVJ/HgkzZgLXNalPLj6QuoLmFK60JAjOGZbqiziEheUbmNbtRJrVxhozOCfHIVXRr@vger.kernel.org
X-Gm-Message-State: AB4q+uFaT8ijV5R9T9C3zP00d0rMyKeARs+4Kl425cOf6OvPISNpF0MQ
	H5cQePJBZIXKtrgPZdqPBr9QgouL1waVk2KnQ2msz4Hv9F+E2V/m0kIkq6TDfhBIm9iiiYmZ4pM
	hpslaJXZglJAMFOc0RFMn16dXC3RLAZ2bRuLNkOU9rlxSYaIRQWZULFYI4tnYNaDm
X-Gm-Gg: AZFdTZc4/lxDwhn3aAJ5jER7HFNyPpXYef/6dWaFqq2CorOzA7fvFi/NT83isf6+CVA
	FEmMXIFRHdnaFVHFcFSEkQXDQQgiuMRk5Zm2/R3mXNKWIcIPDIvlD2S/6kFvp79/Ugq0sqGJ3GX
	+bg33n9MwyijQyxxpdjI+3nyWGRErTpHUaDhWXhSz9L0WLxH2F+7ECs8AM2RgQ3NGvr2UWDTnHk
	BKVvcEJcv15ajrh8pjIWxCCCMXXzDI0l89c37rgUxuod9tJEzcSJX8iRg6a560Xs7GLVhaNu2hZ
	3h1L2Vhz6e0ODbEYWam6bIYqYaOaZCb6be2cP5nAf8Ih0w2i/a7cBCqWbmzmVCsLQgLD00rG9Pc
	vg0+NKc7SUQLmzQJ8u+lrBcpNU+7JG42oSSZ2awUxERKN+EORVnWrpVxV8iXYIJZgMuxHyYYsyv
	FEs8fe78pl8yo6T5jSZxvN/D/S3aNsCOwPS6Bi1aG8sSqgM2Unwna9BnmyCwexKQS+61eGoOSG
X-Received: by 2002:a05:620a:4721:b0:95d:462a:5d0d with SMTP id af79cd13be357-95d462a6066mr1603145485a.78.1798464003471;
        Mon, 28 Dec 2026 05:20:03 -0800 (PST)
X-Received: by 2002:a05:620a:4721:b0:95d:462a:5d0d with SMTP id af79cd13be357-95d462a6066mr1603140885a.78.1798464002980;
        Mon, 28 Dec 2026 05:20:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm26660161fa.25.2026.12.28.05.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:20:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 15:19:55 +0200
Subject: [PATCH] arm64: dts: qcom: qcs8550-rb5gen2: disable L1 for the
 Wi-Fi chip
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
Message-Id: <20261228-rb5gen2-no-l1-v1-1-15ba5e7eff37@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAPphMmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyML3aIk0/TUPCPdvHzdHENdE3Nz47RkMzODJEMjJaCegqLUtMwKsHn
 RsRB+cWlSVmpyCcgQpdpaAGEg3K5xAAAA
X-Change-ID: 20261228-rb5gen2-no-l1-4773fc660b12
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Joe Sandom <jsandom@axon.com>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1501;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2hVgkvxUzsMBKAxMVKwyLpeIt5VNiv8SxF/lR2TawoY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMmH8qnWPIYX5vLvCIEkFOjRKwqe2YPWpRXQ8s
 oFz/XE8IVaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazJh/AAKCRCLPIo+Aiko
 1fptCACbKjNjVlrVNz+1N1ZLh92US0WoznhXm2bJ35Omwf1pGJiBNg7wQT5GTT75fQ3qA9S0yRD
 rQLxbNsqbt38QwnvsxXR6E/HrPDB5CqQ8vcm+/ssGtTpv5DcO2msn2r+lo4OieGJGP6fVz3S1iY
 5G7bBnrHQNSdBHtNwIK9wJA3Fw97iL2aDhb8w0LdQXBCX0qqOzszHKfeo48WMW/Wi6UZB/ygBoz
 D9ebEy89CHe0Ce+L0/F22XosFUM/Hf6PIc+QwYe2fidDcX3u/i6tW1VPWIeBTVZpYYgmwqYPC9l
 VzGq2ygvdTylGGyF6/FG6kYncJMunV3ykvdpxSgKLc5U1D1h
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: TkgG7isVpC7wlvsJ3vTU2iG7zu6FuwKQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfXw7mtiVL2MzlC
 FPuAPFY+ZdvFV/x5QN5+kdS3HWESvyBQAsrRFJX4RB5FC21QlFR5u5+db05IMRc1hloglVXOI4z
 k9w/216DylY1mxqJoLw2Lg7+GUxVfJo=
X-Authority-Analysis: v=2.4 cv=OYMNnRTY c=1 sm=1 tr=0 ts=6b326204 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=iZHGr63XvWXUa2g3PhcA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: TkgG7isVpC7wlvsJ3vTU2iG7zu6FuwKQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA1MSBTYWx0ZWRfX6p967wOnfteR
 qNIJkfm0T6K0XehK9Js/rGYQANcx/ReDML5cWiVajMnN8QSenldQMbDutT6JIYz7nDsb72/B0g5
 rMCzFbrZeEuqzsDA5JDCP/UvrCegdg8VSVz1PSB/2D05HuCqRFU0OJLlxXpfsuUndmNR2s9ujgz
 4ZvdEw1eTfO6libnz+hbA405qVtcrnq5SWUkSjr/KIVdim6RZph7vyrpGlKETSPYIYnBQXrLoqc
 WK0oVASty7woNX9csh5dGf6E+MTjNaUAOEn1Zk2WvxTu/7uKhUJj4+nYrnXv4Fxa+XRoLSo+Lw/
 MXLWg1rmZwSlOpoPZNJwgneAlgwx+JwMHKvgsw3+OWPkQ526u2y7NxzsyQ5L5QpV3JPBYr26A0F
 ZOlAqvjGMSGZBYPKuC7c3E73qxRFoAcZRkEO9hSZ5dQsVb3FVfgP27hdFAaN9hIhF4KCd9OWA8b
 twOtSXxp5wz/vkHKWXg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280051

The WCN7850 behind the TC9563 PCIe switch stops responding soon after the
interface is brought up:

  ath12k_wifi7_pci 0001:04:00.0: wmi command 20488 timeout
  ath12k_wifi7_pci 0001:04:00.0: Scan failed -11 , cleanup all scan vdevs
  pcieport 0001:00:00.0: AER: Uncorrectable (Non-Fatal) Error message received from 0001:01:00.0

Wi-Fi doesn't work, and the errors make the board hang when it powers
off. Neither happens if the link to the WCN7850 can't enter L1. Disabling
only the L1 substates lets the scan work, but the errors and the hang
remain.

Disable L1 for this link.

Fixes: 33cae252054a ("arm64: dts: qcom: qcs8550: add QCS8550 RB5Gen2 board support")
Cc: stable@vger.kernel.org
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts b/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
index b7ee1573cf67..c53c30e8d8c0 100644
--- a/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs8550-rb5gen2.dts
@@ -1210,6 +1210,8 @@ pcie@2,0 {
 			device_type = "pci";
 			ranges;
 			bus-range = <0x4 0xff>;
+			/* The Wi-Fi link dies if it enters L1 */
+			aspm-no-l1;
 
 			wifi@0 {
 				compatible = "pci17cb,1107";

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261228-rb5gen2-no-l1-4773fc660b12

Best regards,
--  
With best wishes
Dmitry

