Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145860;
	b=KURYIZNsk6VGcmt32OkMrR149JATwNcpdGgvY+MBLqvd39WG3ZJsppczeilfh7FvddFl
	 45GAwtOzemBComC0sq4j7KlAvqHy4tmcQD3uy8DM0g7WeZNLcME9yz+SB0KN8QZrBI9D5
	 tuGmpIpMKc+onqE+ws5jxKZkqRjso+PWEJ/J5CXtc4UPYsY/Rz1guvkhqKY5CYVMZzCuG
	 ueVFRBLa9lp58dFmvpH+5j6D7AOcKqljbwZL+ZPalaqn8M6hNyANgZMz+lYtYyVFywHkW
	 znGkeKSDjTsiBEp0FFIX1kqrNra4Gr86JsuV0UeCieJX7ptyQ8J3QyoLs8e1TueeyzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145860;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=n+8BkOlrmi/cUMo3Hh7G4ZMHVXWz8QL2DpWnzOKwYUI=;
	b=VsNm2t1QCi1Lea1Tske8K+hCS/YSya6sBC6NbbhCMuyAz00SNwfyM46iqrWvRplZKT5O
	 uWON2smhA7JsS14iKSTGGRCPjN0V+HJEcDbpNMUOK19xBpUlGjiXEYEMpe5DKj4zYrIpF
	 dztY7gn5o77Qdbdr/QXegbdBjukdEA/gT8mB2X6wg7FDS6BtKg1Al7Ce49Fvfu6kVlqOd
	 9md59E66HO8X8sUfpj18dUygaxE+XGgx4HWLS3SHdjAF/lojapgRqDMtTPAS4k4iET3vy
	 VKwpgVYJnDKvCYypTE2zIFZEW9C5CQQ5WPN8kFzUqHfzG0voyinuYGouGmKAKKsw1Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mOvmBGSZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EzJjvEyW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED8E606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 17:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DED8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mOvmBGSZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EzJjvEyW
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6ibA2347393
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 17:24:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n+8BkOlrmi/cUMo3Hh7G4ZMHVXWz8QL2DpWnzOKwYUI=; b=mOvmBGSZpfU7emed
	NyhJ7qR32jFb23fM0qvmDvgmVON7cXhlK6DVpOp+xTpErce1yc4N7Q0zszSnKb2R
	Cix4PCGgY4wkOSC3LWFzdsuQugg5eU4ytnBVcDCafzBpEsnFrBgovMFL2/ADB/lo
	u3/aVlZV3Ip2LVgOAnS52Bukcz2tlJ6Fi4j1btLi1ftDyNX9vM6BHXgr4b0W+QZt
	7hLvJA4yAJMxgRtXTufbAV3gLV/SolYoVp/vsWivqSmocXz3NvMNRQ/g44tUg0p2
	mMxZiZaS7RafBXyBzc5lRKqA1AquiuGQXpuAtCVVJUNKSai6pnlOeK9b8BxkT3pt
	QTIiRA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadjpyg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 17:24:19 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso13992325eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145858; x=1796750658; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n+8BkOlrmi/cUMo3Hh7G4ZMHVXWz8QL2DpWnzOKwYUI=;
        b=EzJjvEyWp7WXZ08mm5f6QX+LvUVOTaeVupkIRP/soQoQFmHJjnzaBjCOhTLQS6p5DB
         iuGOXdRSxnbHOe9AGxHB8E+rX6CyEyi4W4qZJQ5Yw7C+EMgpXKCno+tvn03aTyOwKuYb
         tdmec5ifcVlDirMvfe8mGR55OW+oEPBfIKxtTGFSBv/3+4ObmKMDWE/EEFqQeuBnbXH7
         BeqmcV0v0xqNZAXveY5rI6UU+S/O3wPZUYjzEOSFtfVwmDhukn9v89U54c7fqdG52o83
         aX344vbSO57oGxiExdfLThcgFd3OvEpmvZso4d4ekf2TLIo7Q0DaouVvIoVDGLcFioGv
         ncRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145858; x=1796750658;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+8BkOlrmi/cUMo3Hh7G4ZMHVXWz8QL2DpWnzOKwYUI=;
        b=ZN8SuhDEEFUPrlzUAuw8EUkVsC4NOcBnq4iPJ3yPc00caC2YrFPjEfGlGFcDN0YcOZ
         yKWmJAeun68pqJylBNymLdaYJczbTqEdh5KBwT5d3qjZDKyMmHG5r8uBSeNbS6w08bl/
         J3AfuE1oU1Sbky0TnRZEc62j8gPbrDPu39KXsrXkcE5BpkrdmUpue6QjdnELDWMnbZAf
         /y6ER0r3A7aFEyn4v3Bmg+PdgLTQmx956uGKqkvDw+jesDNdVvjVgohSkL23W6nIFvSL
         XTTZ9Fv9ztcXthE/n83luWcKoyRXtae6z2mNiK5ckokGtMr1m3caeeb6TYERXLPAKC3M
         GlWA==
X-Forwarded-Encrypted: i=1; AL+hErHU19Nl5YL5MaDhl/8JUKShQ6ey4f9K+pVCXUUynXDt2fTGlajB7JquI7hMKuKxJv68BcfAnQmY0jg0@vger.kernel.org
X-Gm-Message-State: APuU4Z/dDENfmeJ+qV70Nt5urLjchmPGW6c2ZeXKl8FmtidSd8KdN6Tp
	exUkWgzFlqpIL5ejYPXN0Vs1Yo9rCG+PL5cYeejrFcGut5jx/uDbfv2Egta4BzsA5TV7BiCJpRm
	VZXIVHS3i4HGdGaj53Qqh5f10jw6aguVTlWeGJjv5ipgsZodrbVM1CbkW/1hOXpef
X-Gm-Gg: AZFdTZdh460LneEugHAfB+BX+txFANQkX6O4II/g2D8bOHk4bIgWbPvTxYoHXh7AdR+
	mO3/Xh8lEVZmQWkbiyfYr9WQl10+SUGDB6u4gXXeck9qqM1f0oVWlT4LJS3i4Z+c0JsBJ6H+b5T
	wrDwqhy8dPnnChTGyL6c60obFQBG+6kiL9TC/PU4onJTlIA2cYWzcBhHGYzR0oA5Ll533pkjOtt
	eoWiwswaeIBQgr/BLSw6umx4Q3pwMWtX4xIRzaTBmmqm1DTqaErPFv/4fiHj4unyEx50sIlvVKE
	sKFyPMmK64XTrZmzcuugA42VeOkvkMzg5I2G/v0Db/uiC1OtzrX1vChNsRNQhpVmRCVcAow55Qo
	5FmFQ4Edmua/lgmWmuNOKyj+B9hRAUfGwhb0lTp96fHC8E8ma8AbetaLP/ZSFyqpi7nLw9vu0Xw
	==
X-Received: by 2002:a05:7301:424a:b0:386:b132:6eaa with SMTP id 5a478bee46e88-386b1327096mr27332687eec.16.1796145858442;
        Tue, 01 Dec 2026 09:24:18 -0800 (PST)
X-Received: by 2002:a05:7301:424a:b0:386:b132:6eaa with SMTP id 5a478bee46e88-386b1327096mr27332655eec.16.1796145857759;
        Tue, 01 Dec 2026 09:24:17 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.24.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:24:17 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:27 +0530
Subject: [PATCH 7/8] dt-bindings: pinctrl: qcom: eliza: Add gp_mn function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-7-28ff4074e09c@oss.qualcomm.com>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-GUID: anorfBz39XU4y8fBf1X_h5nEEayyrIFp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX/th00sDJCTOr
 Rw1oivB990egJpwrmLqCdEO2WczmuL6ZHawFymD9elZTwIR19b8gLXqUS7noj7GDUcGe4FP3E+R
 tYbAYCG13txoPoAoU6KfsHXh2zfwr8Wf6/LPqVRwoFnQ7jeC0XtSY8mJ8gOrl7L+lTlm7DVxBw0
 nPrbHCdyBidkBjfG/nHy/q4DLMSYVYEbjwC3dvXwofqPF44lxypHPuqCEg4Zk82iAzf2TUslKv5
 jdQnkS42/QTK2fKh3la2ncgZugx+qYA2WANHDl8pgyrLiiAciT49JmVel35htoinH4D5eEsiWeK
 0fnQKLetHjnloum2Inj79QO74Qefr+Jo2nQEhudHrN1Wn5xuWpl+AIX69T6js20orwbg3IFKoTn
 W7mFCQqftYCqQYA3LncGpjucnUpS/aLc4pgd+Nps6AGLyKo5zotNEB7UHFPghtBddeXdQyPIr28
 hrjuQgEl7ryO5l97oYQ==
X-Proofpoint-ORIG-GUID: anorfBz39XU4y8fBf1X_h5nEEayyrIFp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX5NsoMGzsKwkV
 /83sC3HKQxJU4WXQma0A22hlk7IovCVmtVUizoKj5oCqu6no1dTP4J/8plwyd4Q/ofT+ooWkUol
 nhEuhKktUOwK7XtguIb1RGb/0zq4wFk=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0f02c3 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=z-oO3ID8Kbhv4MXXY_oA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function to the list of valid TLMM functions so
the GP M/N clock output can be described in device tree on the Qualcomm
Eliza SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml
index aaaeca8e7bb7adf5743e2a6cc0c58fce0b81cebf..4c413d082a163aa2e324c9e8f4504c417e32de58 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,eliza-tlmm.yaml
@@ -72,7 +72,7 @@ $defs:
                 coex_uart2_rx, coex_uart2_tx, dbg_out_clk,
                 ddr_bist_complete, ddr_bist_fail, ddr_bist_start,
                 ddr_bist_stop, ddr_pxi0, ddr_pxi1, dp0_hot, egpio,
-                gcc_gp1, gcc_gp2, gcc_gp3, gnss_adc0, gnss_adc1,
+                gcc_gp1, gcc_gp2, gcc_gp3, gnss_adc0, gnss_adc1, gp_mn,
                 hdmi_ddc_scl, hdmi_ddc_sda, hdmi_dtest0, hdmi_dtest1,
                 hdmi_hot_plug, hdmi_pixel_clk, hdmi_rcv_det, hdmi_tx_cec,
                 host2wlan_sol, i2s0_data0, i2s0_data1, i2s0_sck, i2s0_ws,

-- 
2.34.1

