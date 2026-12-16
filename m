Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423993;
	b=kd8F5vpji9CrLCy4fv5BUvavoAUlR2fc5aSMJAdcWYe4wke46L02VwXg9Wl/wJFpr74C
	 BH73HgmCs1UOtGAgo82T8wP+ayVE1aYwFSrxtwx9uKh80BzujjV1Sy8sq5CdYTYDpDr/f
	 jkWn0gFey9A2RZWKeg7+CPqEOPxvGWQ9fDBbOgDLFGSv3D7GWR+LZHIlJAZZtPkraP95X
	 MEHVGqLU7oggv4/21zzdp9DKfbDp+Xr1WSa/DgQeOUvtyHlywcjcpUacMjecgQ1SgdHna
	 n/7raPi1L1p8pjU3VfpKbWSaUdV+NVJEs5KwB3+XojsbTeOGsq9vSqO3zrqfmrpMR4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423993;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=;
	b=Nzb88Luw7igv8gC0bgNAmz04UJeUwHkDcfBBlb2WQo0UlpoCu8sAHuiyGZP/f61zQzGJ
	 XpJdXVCO7oR1oGvnGKiR7IVAsVXwzbImIhAF2wGcrziEY7z3es1zhSQYJbSdn2jETZKkN
	 bsFse+zg33ZK7GJyG8HkgjUOuLhURNKWTNTTjNEN054KWEakewCfeSv24gVeX3pEcbEct
	 39O3eiko6SUuo2WreUMH7saUInba0sRjN60QnVqGqhzjzGFLFIsMGUa+yrowD8+r7ylat
	 UMlGNoatMEcMlfJs4RlT8q7hO7v+fUncSiwgYQm5Br31I9JAhSl870i806W3+3w8jpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HubM43qz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fa3pcrgB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C036A606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C036A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HubM43qz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fa3pcrgB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbIUg3910480
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=; b=HubM43qz/gSj4a25
	NCdvjXyYfhYFdHFhNMcutRLXLoxXlnx+GmU3wpMnzLCTdKxh2zPk6tqJvzx12Gwb
	fX+LuK6+kkLf9GAnypI7bqcs5SjhhkK6ymR36zQlUlCtXNiAWcXPZKL9wb2TfDXY
	vpS+/qjWBlInE0sxHhKmjFGkuSw4eK148yf8qn9YgMaeWEN9N+m31bmWlcybL2+f
	wmoP9kdSuXYenZN4oTXy4p4qN2uLFJPBISyPuqbnRY76YR4Wzp+NhRxaeb+YLy1S
	L5u3O6OG9+xzM/46ik9NOIBIA6OJApRl4oOtsjdA3P+u38ajEOlkc+IQGNoO8RtD
	DtRSmA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2p8s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:26:31 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso1963997a91.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423991; x=1798028791; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=;
        b=fa3pcrgBOKQ5BcwPo5LlxcIUYJ3Bt63qWXmCXNZXdmdsu3uLXTKsf8p+kQ4kDEbqyw
         BNix2zgG1oCYwWa60oJb9tLhgvxSy9+4F1LyUwcPfVmqDWRVsOu5AAxbJ66brAnmvhVi
         fQNjZs47wbdp5Fgfz29w6TgOHhSoLfEf0rGJZKICFmkAmXBsiva6pBaIIPdXRWg85PmQ
         ruf7lnG1Xd8wpew74SZnvpGUDUvUr5mgQ1Q2YwAoy5Pr3yGxA11XOshr5M5onukPuDaY
         OkakvsyPxnvIULkQZ/ECDzDCqSi3q25T3ZUOgfyPtxgmYht8B35vSrSFmWTsC3jGsAwf
         Yzhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423991; x=1798028791;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XAfYPKB8WGuiUzm+MEROZGxrNhlP6ABPiVA2+fwSdfI=;
        b=NhD8AUZD109J1NjW4xncHaSJJiqkIpLUKT1H/tPb4uycUUyAfHLGolRph3/+XiCKws
         pArmWHmKNq5lbacLmfMGpJ30nRrw7HDn3eKJzttJNcwu29jb/Ejt7k/j8KUZykJKgIpn
         F2yLGdY93HBCUwjtFxL4CwRZPNA2m245XPU33i869M0+Any3yue5cPZWFW4u3kivOv89
         KwX0hKBh2liJ+BSeljMNdenwGyLw46+xaDoCGI97B3JJpRT1Hpo1ap4dWTEkjR7A6NJG
         QVHHrtd6Sw9XD/Mj4zSO4PEJdROhptM+b9zoV4bNg4lseRK3wA3Co9K/g5mTUZQ5qqad
         kL+Q==
X-Forwarded-Encrypted: i=1; AL+hErF0jjRKNJDYYN3p9nUA1P4qUBgCjFNpm55+8xoUaDkj/ycPq0tf8RiGA5tm4WhUsesIuzY57FZu14xC@vger.kernel.org
X-Gm-Message-State: AB4q+uHu4abgv09/1tDLhkiPAUD5C7rvzCzcGrRWazbQcY9NvRIENy0a
	g2slWVmXk1omAJFNAQvCIfq7ZdqznVwLAsnbUCLxTX3EbHJu3u3vSOYfWqSglOKubK4CwiGJP2X
	jynSTwrIz23rPGOV86yHmgqDKA7JNBsmvlWpEKhjnnSDtpwtCf9q5h/wRmQh99yNT
X-Gm-Gg: AZFdTZctgqgdC6dvodbQbKIsn37UhCBLtA1qJb6WSscN3MeTQb7Qn9+As/rPUGOzB+G
	PvUN+rTHJe0u6EqQK6xi35Uw0oJ7wVkZxTQykqvN2wjeaXa39AkVVWAw9C/8ptQxGvif5i3BYaT
	DXPi9q7QOWNoMaW2HVQ0OHqKNPkUf7qpJP3Zoi83vLKrBdBna+7cJhi3aY2ilviSuMqxrBG1Kwa
	VqtjwwOoO+q35PhqoyQUaR7eP3HRsqEjKxF2bmanmk9aUeSDSgDh2Zo+LMpGdP4sKozPaOSaPkK
	GsmP3LBiY77ncamAAspQ3ZylmdSPGEshD4pT6SktY2VrIaDaVpjl0hKSBpFv9W8JWSzBt2RyMRB
	H4u5RnEn3xxaKaDAH7zbyTnFpd+1RMx+7D3pEcZx9+jQs7rNjzmPUtN/JtdhCFm5i8wwhx993yj
	qO7RlkXfsyomj1XxM=
X-Received: by 2002:a17:90b:1f8d:b0:3b0:a37a:230a with SMTP id 98e67ed59e1d1-3b94607909amr2244299a91.25.1797423991336;
        Wed, 16 Dec 2026 04:26:31 -0800 (PST)
X-Received: by 2002:a17:90b:1f8d:b0:3b0:a37a:230a with SMTP id 98e67ed59e1d1-3b94607909amr2244256a91.25.1797423990599;
        Wed, 16 Dec 2026 04:26:30 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:26:30 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:55:42 +0530
Subject: [PATCH v3 07/10] arm64: dts: qcom: monaco: Add support for TSCSS
 node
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
Message-Id: <20261216-tscss-v3-7-28cc093b4321@oss.qualcomm.com>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
In-Reply-To: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-GUID: h1M9Aqs1WOVClsUtGTXaN0h407WK3Gpv
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b228378 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=03a50ROZyo0H9j-jB2QA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: h1M9Aqs1WOVClsUtGTXaN0h407WK3Gpv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX/ZnKKHSrTMQo
 f4XhkS34Emk+SydtNsE3IRGsHeapJmtIZWIM3KWpcHVN1x5l9+nA2ncnFaDEizW9K/CWmm2MUQJ
 KivMGH9A5Kv6ggNJ6NpVAawk8G0E+oA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXz5Y6UnOwrnBz
 QgsjhVEYKN6K6JzJ5m61uI+PC1PCpRQ7xsKT1bmXJh3jmrnx4ivnl1vF5ZQ65NTZ2j46flVx3+y
 8Nl/27E5Eb5qE6NLY3kjv37/EUJdXegA86DfR47pf+MA9olGTyMtU/4VbFScx712M4FQoUGY0TD
 WfohYYUN0eTVm5b98bHFnIdy1JR9k1+pqRWzQB9w+mypKwqdzn9+YXGX8oEdSe6SZzK6+idEBfh
 C+9+hLhS4/wWVkHo18SHTMKY/HFkZaTAy2OfH47PqmMfPrTIhlDZS55c23PQI3rlYxoWZI5zvMi
 t5ACx7ix1gbQLeo+VRDBng6SP9g7m2EV//Udi+SOdL+lR6Y+QxAZ8aK2nmZM8AIw+lN0JMeDV0h
 6zQ+qqv9qDli1a8yIv+5+vlwyiPcSKBbFdcF9WjCqnRbEM4KvNk7MFkuXWrFXN0IMqeueYwqb5v
 2A7RdFgOWmLIdkTTcTw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

Add Timestamp Counter Subsystem (TSCSS) node support on Qualcomm Monaco
SoCs.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/monaco.dtsi | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/monaco.dtsi b/arch/arm64/boot/dts/qcom/monaco.dtsi
index a4943cbcc96c..c3ccbeb769c5 100644
--- a/arch/arm64/boot/dts/qcom/monaco.dtsi
+++ b/arch/arm64/boot/dts/qcom/monaco.dtsi
@@ -2684,6 +2684,19 @@ pcie1_phy: phy@1c14000 {
 			status = "disabled";
 		};
 
+		ptp@1c80000 {
+			compatible = "qcom,qcs8300-tscss", "qcom,sa8775p-tscss";
+			reg = <0x0 0x01c80000 0x0 0x2000>,
+			      <0x0 0x01c90000 0x0 0x10000>;
+			reg-names = "tsc", "etu";
+			clocks = <&gcc GCC_TSCSS_AHB_CLK>,
+				 <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>,
+				 <&gcc GCC_TSCSS_ETU_CLK>;
+			clock-names = "ahb", "cntr", "etu";
+			assigned-clocks = <&gcc GCC_TSCSS_GLOBAL_CNTR_CLK>;
+			assigned-clock-rates = <15625000>;
+		};
+
 		ufs_mem_hc: ufs@1d84000 {
 			compatible = "qcom,qcs8300-ufshc", "qcom,ufshc", "jedec,ufs-2.0";
 			reg = <0x0 0x01d84000 0x0 0x3000>;

-- 
2.34.1

