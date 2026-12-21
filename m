Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859187;
	b=iEQg2d6Xjwh+N+YZ1Z9gMWmFtIum5/VFQsn+mTpDWAPASpw3jgCJfZwfDCOj+XkwCHpP
	 UZN3dwzhhJ2bNCvr+2yubkJ2q1P97soOVWuQXXEkdfoJwRQkVVlUrGrkkb040NBAhBeJX
	 14k1UX32XrPVfBN/TSvVuYmV29SLacS/WgwJaBBJRJif57/Ffd7Xi9lnRpbX2L40WNEyn
	 Pj/BG5UsPWDWGACFwsWpe+59IXr3cQtxgNqeyGS7ksRd0Eyo14ogrQl+qMperIelCZM9R
	 K8fAoDCdPBMSMPdli0yuuGbmoIPEgSri6lzByLFiXOJ6tVzEL885tG0uV4Izv4+7YRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=re6Kq7dxiJiq5GPjQ701hGq56xnYokLuWY0lfS/iyDs=;
	b=Cw8yrVTjpUtf5pGpf8yiATZM0SQT5P88dz+U5IBZnMbB1wgAaiAJhIBz370ZQCUNQ8mg
	 p1xD4Th5f7NkYukRv0A3d6pWaUsgQtyLcRO1LXz4xe5tN8ohWKX5BjpMgJ2DwEVVoER4v
	 0Q3DQp39Be+Emi1Wwh3y/nx8SJBHbJb6z7yfvhghRsNG2ADfCy9VdXSQQHNaNFcposodd
	 aaoR0QqPpvUAtcSqrxVj8ZiDqZa1c4QxzJ11x1Xaa3bwsr5JAiI6urBMOk56BFa6g+Qgg
	 Teq9AKons+S0XWDlVER5CXkhUJAYTaW7BNae+h7Q+ReDSEh+kCjtD+zloJLvP1uVR0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OvBRxcJK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OtuOfjW8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8132606A334
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8132606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OvBRxcJK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OtuOfjW8
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV6Wq345725
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:19:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=re6Kq7dxiJiq5GPjQ701hG
	q56xnYokLuWY0lfS/iyDs=; b=OvBRxcJKpfeH7+iNs35H10tkDX1vp+vI0rRWfw
	7uRkmzNNGYIAFvXPqd4gQFq89p9x9OMymdmFLRjarIyYEFmscp46Sp81F7AUa4Dq
	7fArhwdJnM8seHff0zkWBil/gjr+IzZkvqZPi8494EZPZBkLJ0fFWLp+e2TnF8+J
	+OKlFDUDoQR2U62N/+yOiV025X9Z1GCBeE6wrcGRkEOONgWdK7JA3ezZlyrJUDAP
	GdflljyTS055lTCqH7+y7F8unZA0Hd57JyZvz9spg9f5fPAwf92z6fNLBedxNqlI
	RARlEfpIzub9KGRxBOv/aSjJjp42ua/Q/RaYGacW+Pxcdprg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0f0j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 13:19:45 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9b995a7dbso83956a91.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:19:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797859185; x=1798463985; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=re6Kq7dxiJiq5GPjQ701hGq56xnYokLuWY0lfS/iyDs=;
        b=OtuOfjW8U+QUa8QOOHdRmtQcPe/HQENtv3qQOyObE0p4sRIeNP6BrvEa4A2/mZzKrd
         XeuBcASylIC5rpSStGCcd8PZlYXP2IQ/ihH946Su3ipPsjNuWJqXQ6a5KcrfjajGns5o
         h84Lw+E/pFR5cttAKTNdQMS9J4NOVi0VQVZPrPE3rqgFfi1Wiyylc1etmnrzvoxlqeSk
         Tmx9LVlZfAmtV3xgOOyU4HF3cT80RMjvB3lIzkrhvn6zniWMKJosctI1YKhp4r3GOICz
         9/KeRIDEUc88R2iE2uwkLJHEWaAeHpA/86qVU26AzlpC/68phHAJB6T1+/Gf7qwPU6sN
         tlmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859185; x=1798463985;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=re6Kq7dxiJiq5GPjQ701hGq56xnYokLuWY0lfS/iyDs=;
        b=K1UL1SPMxMWDTjujcq8wS7UAxb/6c18aKSgla7/rQ8cskhKsgDtwEIXDArI4hW0GCZ
         8X+OYOeb6aaasjYZoQ25q4B/rfgXTcs1ljo1LZDpilVk2wjCWhIPfpI0OMIByQWKlRUN
         4F8Nm+8vPQg+6DU9TnRD+lfXYVLepr2W7Y2m+vnh6X8HuEihMc/UsNjcq1VT8eeT2/aD
         2andXFmV+Lr9JiONCodUra8t2EL53ulhoYWt4YDO641//wX4DLNoYjxdQOfIP5pYA2qh
         B8BV7p40ZdoVQYIFe9DKWPZPLFfwFX2Tu0ItRIsfVkUUMQdfH3BJ2trytHEajk5UhVpJ
         4IbQ==
X-Forwarded-Encrypted: i=1; AL+hErFVeKLrrtzG5IBZFR/U01Rz3Ehg9mbDwOdM9KdX3AP2+5UmfpDCb5m+lS1UlTRB3opcQYjniTHkTCw+@vger.kernel.org
X-Gm-Message-State: AB4q+uHClZuyfxU3jWitdkBiKdk3yRsU7u5AxcAK+hpdy7T/pFmH2J/X
	YgOeXwGZWzesAEoTPqjRwD6Snw1/df3pLys5kTQQLulf/KY2pCAfEKlQWsAMCRH85W8app4vqX8
	bZ6XQhKpEgGAHLCj/O5NbBucV179X/i3y4Ob+WMRPLGftyvZKEccy8/31/QVEaxRS
X-Gm-Gg: AZFdTZcm/VOaZaAFdWiCfIFZFtGM2nOSYVeaf13zSIrhiwpKIgTNlslt0gEdbLDWzeI
	6llWqroJkJKWOvSxafaJ14oAomdBoRqpa5YO+pxvbd51T2WtmgrDoC53bNiOiz0QfeMAXqvNQuT
	9/O34LBNqWndF1xbuRyQp9UI4ermc+qKx6Nz3alfIe+8m9t1SKt9kf10k2HU0NgFnUKmJ20C11g
	6vSO09SygoM+88B8aVI5rtNBSwbEvYZTmrCsuviXx8EkNVL+8aq6NOyTMPCTS9RPFRBA4TNFecT
	czVZHEh/MlE73Q5iKVAgA1jLFWURze9JGkzuaR9+pVkgzeRy7zFgaiVrcoyoxqrDpAYS7ajHMUC
	l84oc0CK2SK8UaOeGVCyJp1fFUJDYnR3OTyeK07WcEoozNXlv6xcqc3VD63ousfzHusioV6vYdW
	uOmAPuMm02mqZ3hqFKoFIL
X-Received: by 2002:a17:90b:4ac5:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b9b41c7325mr3766035a91.26.1797859184962;
        Mon, 21 Dec 2026 05:19:44 -0800 (PST)
X-Received: by 2002:a17:90b:4ac5:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b9b41c7325mr3765999a91.26.1797859184296;
        Mon, 21 Dec 2026 05:19:44 -0800 (PST)
Received: from hu-vdadhani-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm11905064a91.6.2026.12.21.05.19.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:19:43 -0800 (PST)
From: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
Subject: [PATCH v8 0/3] Add Qualcomm i3c controller driver support
Date: Mon, 21 Dec 2026 18:49:28 +0530
Message-Id: <20261221-i3c-qcom-geni-sdr-mode-support-v8-0-592e26a7bb26@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAGAnKWsC/yXNQQ6CMBBA0auQWTtJaY2oVzEsbDvimNDWGTAmh
 LtTcfk2/y+gJEwK12YBoQ8r51RxPjQQnvc0EHKsBmvsqbWtQXYB3yGPOFBi1Cg45kiocylZJuw
 oeNe5o3fmAjVShB783Qe3/m+d/YvC9KvCum5KBHkKggAAAA==
X-Change-ID: 20261210-i3c-qcom-geni-sdr-mode-support-7ecb3734b309
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>,
        Frank Li <Frank.Li@nxp.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, linux-i3c@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859179; l=14399;
 i=viken.dadhaniya@oss.qualcomm.com; s=20260324; h=from:subject:message-id;
 bh=yfIa3+alL0vP9peNfoEN80PhVWqrJ7PyROURx9cBQCM=;
 b=vO5pg1X5BzBvhnc0UIM6TeOi6+eodq+UP+M1Tawv3zFNfO6En6kn9M3IPG0SvrQux3QVjMxX0
 3rWzqM4vb/bCmkDP3DXEhhKnSCuB5qHwioKGjAcD2N+pNrIh50UUetb
X-Developer-Key: i=viken.dadhaniya@oss.qualcomm.com; a=ed25519;
 pk=C39f+LOIGhh/02LQpT46TsUSXRvBn9qXC8Xb26KJ44Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX/9j95rA/kUJm
 VNEiJ6kNEp6nGW2L6dsjSinl/7M/ptl/mZcjA9p1Rpdd3H2YVggrKdnlU4VzJaqMjYlxy6DpHWd
 hrUkTlrBqSqrSdJedVC8TNPMEBcy+5XBNBavikCULRM5blr9s/pA6JzxsiX3GKXDTqp1RnB1aer
 i0ReVhXoEFq/xfIeH2E456SvUrFJIDnORpHrv1lqcaZUoEH242klUeDZaSV1qcvNVWhbDGfyleA
 2GGkUPrBneHMjWN/Eejw4Cj6VweKAhVBCazAzYrIiiRYFnOEQUgKPJlwvxGhW2XETVyCsE1HZGD
 maXG2sL03Fs3LwxvZajI2ovxshAwIdTSHeLp4b2tcnVw2rrze/y0/srYEhRUPvc7NIDY+b46z+p
 EmS9h5pxA9uvUVbI4w+8S5SbbiYFaBO3rRC8leHYWynX/NEVHwRPQDkM7GWsbKUmg+sCBoKuwZi
 /pi5U38AiAXDb6gp4AA==
X-Proofpoint-ORIG-GUID: 53_z59Hn8YpQDzjJfHPA_pUKrzDPVJBi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX07JJiZL3IRqR
 hnQ1GmAjOvh8TYZDoDsoFpE9vMlJdB0hfyXxTtYuS1jPGl0rL7ZNMpfwqFLy83ZP6Rn2UVFvDuK
 zMxFBSXEaTsEu1t3ZHRol6Fz4KWYweQ=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b292772 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=P-IC7800AAAA:8
 a=8AirrxEcAAAA:8 a=JfrnYn6hAAAA:8 a=uGeBCsqDftBCGbEDgNQA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=TjNXssC_j7lpFel5tvFf:22 a=d3PnA9EDa4IxuAV0gXij:22
 a=ST-jHhOKWsTCqRlWije3:22 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: 53_z59Hn8YpQDzjJfHPA_pUKrzDPVJBi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

This patchset adds i3c controller support for the qualcomm's QUPV3 based
Serial engine (SE) hardware controller.

The I3C SE(Serial Engine) controller implements I3C master functionality
as defined in the MIPI Specifications for I3C, Version 1.0.

This patchset was tested on kaanapali MTP device and data transfer has been
tested in I3C SDR mode.

Features tested and supported:
  Standard CCC commands.
  I3C SDR mode private transfers in PIO mode.
  I2C transfers in PIO mode.

Signed-off-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

----
Changes in v8:
- Take over posting and maintaining this series from Mukesh Savaliya.
- Update the MAINTAINERS and DT binding contact to Viken Dadhaniya.
- Initialize the IBI_C block required for I3C SDR address-phase operation on
  QUPv3.
- Update the DT binding to describe the required IBI_C register region and
  manager interrupt.
- Restrict private transfers to SDR mode, reject unsupported HDR modes, and
  remove the unsupported HDR capability advertisement.
- Fix kernel test robot build failures, including missing MMIO/bitfield headers
  and updated geni_icc_get() API usage.
- Clean up unused headers and macros, improve naming/comments, and address
  strict checkpatch formatting issues.
- Improve FIFO-depth validation and transfer error handling: complete on GENI
  or DMA callback errors and abort only while a GENI command remains active.
- Use GENI resource activate/deactivate helpers; make cleanup safe for
  runtime-suspended devices, cover both PM-enabled and PM-disabled builds,
  and fail probe if initial deactivation fails.
- Update the DT binding example to place I3C below its GENI QUP wrapper and
  use the correct two-address/two-size-cell reg format.
- Serialize transfer-buffer teardown with irq_lock to avoid races with RX FIFO
  IRQ handling.
- Report actual byte counts for successful private SDR reads, including
  T-bit-terminated short reads.
- Register targets that accepted an address before a later DAA failure while
  preserving the original DAA error.
- Link to v7: https://lore.kernel.org/all/20261104122155.3789346-1-mukesh.savaliya@oss.qualcomm.com/

v6->v7 :
 - Removed inline functions from i3c-qcom-geni.c where unnecessary and changed relevant
   helpers to return error values instead of void so failures can be propagated to callers.
 - Changed priv_xfers() to i3c_xfers() as part of i3c_master_controller_ops latest update.
 - Replaced set_new_addr_slot() and clear_new_addr_slot() with direct set_bit()/clear_bit().
 - Removed unused io.h, of.h, and of_platform.h header files as suggested by Krzysztof.
 - Moved invalid address validation to the caller and made invalid addresses a hard error.
 - Used the tx_depth structure member instead of hard-coding half the FIFO size as 32 bytes.
 - Removed explicit 0 and 1 assignments from enum i3c_bus_phase since they are the default
   enum values.
 - geni_i3c_irq(): Replaced manual FIFO accesses with i3c_readl_fifo() and i3c_writel_fifo().
 - geni_i3c_irq(): Replaced spin_lock() with scoped_guard() and removed the runtime-PM
   mutex lock/unlock helpers in favor of scoped_guard(mutex) at callers.
 - geni_i3c_irq(): Removed goto usage so register clearing and completion handling remain
   outside the scoped lock.
 - geni_i3c_irq(): Kept IRQ clearance after the required interrupt handling instead of
   moving it immediately after reading IRQ status.
 - geni_i3c_perform_daa(): Changed USE_7E handling so it is sent only for the first device.
 - Replaced pm_runtime_enable() with devm_pm_runtime_enable() for device-managed runtime PM.
 - geni_i3c_master_i2c_xfers(): Corrected I2C transfers to use OPEN_DRAIN_MODE instead of
   PUSH_PULL_MODE.
 - Removed attach()/detach() framework callbacks and the unused geni_i3c_i2c_dev_data structure.
 - Kept I3C_ADDR_MASK within the I3C address range instead of the I2C address range definitions.
 - Declared loop variables directly in the for statements.
 - Combined separate bit test and clear operations using __test_and_clear_bit().
 - Removed explicit pm_runtime_mark_last_busy() calls before pm_runtime_put_autosuspend().
 - Removed unnecessary fallthrough statements from the CCC switch in senc_ccc_cmd().
 - Removed explicit NULL initializers and retained only implemented callbacks.
 - Replaced mutex_init() with devm_mutex_init() and propagated its return value.
 - Simplified the probe resource-on/resource-off flow around geni_i3c_hw_init().
 - Used devm_add_action_or_reset() with a helper to unregister the I3C master during probe
   cleanup, allowing geni_i3c_remove() to be removed.
 - Replaced SET_RUNTIME_PM_OPS() with the newer DEFINE_RUNTIME_DEV_PM_OPS() runtime-PM macro.
 - Updated [PATCH v6 2/3] commit log to clarify that the driver does not currently support IBI.
 - dt-bindings: Fixed the unevaluated-properties validation error caused by the unexpected
   clock-names property.
 - dt-bindings: Simplified the commit message and clarified the Qualcomm I3C controller
   description.
 - dt-bindings: Updated qcom,geni-se.yaml to document the Qualcomm I3C controller as a
   valid GENI SE child node.
 - dt-bindings: Added IBI controller/hardware details to complete the hardware description.
 - dt-bindings: Removed Rob's Reviewed-by tag due to above binding changes.
Link to v6: https://lore.kernel.org/lkml/20250701071852.2107800-1-mukesh.savaliya@oss.qualcomm.com/

v5->v6 :
 - Cleaned up with the alignment and Addressed comments from Alok.
 - Kconfig change - Do not Depends on I3C. Follow same as other i3c controller drivers.
 - Probe : Do not set PM to active state as controller is not initialized yet.
 - Updated email domain from quicinc.com to oss.qualcomm.com.
Link to v5: https://lore.kernel.org/all/20250420081530.2708238-1-quic_msavaliy@quicinc.com/

v4->v5:
 - Define macros value in lower case hex.
 - Removed unused macro SLV_ADDR_SHFT.
 - Used FIELD_PREP to write command into M_PARAM and removed CCC_HDR_CMD_SHFT macro.
 - Include units.h headerfile and use xHZ macros instead of local defined macro.
 - Changed PACKING_BYTES_PW to PACKING_BYTES_PER_WORD.
 - I3C_ADDR_MASK : Use I2C_ADDR_MASK instead of local define and maintain i3c purpose.
 - geni_i3c_clk_map: converted array initializations for frequency mapping as per C99 standard.
 - Removed bus NULL pointer check from geni_i3c_clk_map_idx() as it's not possible to NULL there.
 - inline functions set_new_addr_slot(), clear_new_addr_slot() and is_new_addr_slot_set().
 - geni_i3c_handle_err() : Added line space after each condition and removed %s from string print.
 - geni_i3c_irq() : Used hardcoded value 4 for sizeof(u32 val).
 - geni_i3c_irq() : simplified condition check and alignment with new variable fifo_read_status.
 - _i3c_geni_execute_command() : Reversed if and else block for natural positive look.
 - geni_i3c_perform_daa() : DCR, BCR, PID - used GENMASK and FIELD_PREP instead of manual shift.
 - geni_i3c_perform_daa() : Used parity8() function to simplify and add a comment for readability.
Link to v4: https://lore.kernel.org/all/20250411113516.87958-1-quic_msavaliy@quicinc.com/

v3->v4:
 - Dropped "clock-names" property from dt-bindings as suggested by krzysztof.
 - Makefile: Correct order sequence for i3c-qcom-geni.c.
 - Indentation corrected around print statement.
 - geni_i3c_probe() : Exit with return 0 instead of ret for success.
 - Added sparse annotations around i3c_geni_runtime_get_mutex_lock()/_unlock().
Link to v3: https://lore.kernel.org/lkml/20250403134644.3935983-1-quic_msavaliy@quicinc.com/T/

v2 -> v3:
 - Removed "master" word from compatible and dt-bindings filename.
 - Changed compatible qcom,i3c-master to qcom,geni-i3c.
 - Renamed qcom,i3c-master.yaml to qcom,geni-i3c.yaml matchin to compatible name.
 - Removed const from compatible property from yaml.
 - Changed driver file name from qcom-i3c-master.c to i3c-qcom-geni.c.
 - Changed Kconfig and Makefile accordingly as per driver filename changes.
 - Changed se-clk to se inside devm_clk_get(&pdev->dev, "se-clk").
 - Removed "se-clock-frequency" read from DTSI and fixed frequency within driver.
Link to v2: https://patchwork.kernel.org/project/linux-arm-msm/cover/20250326141641.3471906-1-quic_msavaliy@quicinc.com/

v1-> v2 :
 - Removed bindings word from subject title of dt-bindings patch.
 - Use Controller name instead of Master as per MIPI alliance guidance and updated title.
 - Added description field for the i3c master into dt-bindings.
 - Changed title to "Qualcomm Geni based QUP I3C Controller".
 - Changed compatible to "qcom,i3c-master" matching dt-binding file and driver.
 - Changed "interrupts-extended" property to "interrupts" as suggested by krzysztof.
 - Dropped reg, clock minItems and added maxItems similar to other dt-bindings.
 - Removed clock-names property from dt-bindings suggested by Krzysztof, Bjorn.
 - Set "se-clock-frequency"  set it within drivers as suggested by Rob.
 - Removed "dfs-index" property and manage it within driver as suggested by Rob.
 - Removed "interrupts" maxItems as we need only 1 interrupt in this change.
 - Added comment for mutex lock mentioning purpose in sruct geni_i3c_dev .
 - Return with dev_err_probe() instead of error log and then return -ENXIO from probe().
 - Removed dev_dbg(&pdev->dev, "Geni I3C probed\n") print log as suggested by krzysztof.
 - Removed CONFIG_PM and else part around runtime PM operations following other drivers.
 - Removed Module alias MODULE_ALIAS("platform:geni_i3c_master").
 - Replaced MASTER with GENI in the Title of MAINTAINER file.
 - Removed duplications from the commit log and removed unwanted statement.
 - Formatted license and copyright similar to other files.
 - Removed SLV_ADDR_MSK and used FIELD_PREP/FIELD_GET instead of local bit shifting operations.
 - Used direct bit positions for each internal Error bit of DM_I3C_CB_ERR.
 - Removed Unused SLV_ADDR_MSK and added SLAVE_ADDR_MASK as GENMASK(15,9).
 - Renamed spinlock as irq_lock.
 - Removed dfs_idx from geni_i3c_dev and made it local inside qcom_geni_i3c_conf().
 - Use boolean cur_is_write instead of enum i3c_trans_dir/gi3c->cur_rnw.
 - Used DECLARE_BITMAP and related set/clear_bit APIs instead of manual operation.
 - Inline the error messages from geni_i3c_err_log directly to improve readability
   and avoid unnecessary jumps caused by the geni_i3c_err_code enum.
 - Converted clk_src_freq of struct geni_i3c_clk_settings to HZ.
 - Removed unwanted debug logs from geni_i3c_clk_map_idx().
 - clk_od_fld and itr renamed to clk_od_idx and clk_idx respectively to map actual usage.
 - Added se-clock-frequency to be read from DTSI, if none, then default to 100MHz source.
 - Changed Error log during bus_init() if OD and PP mode frequencies avaiable or not.
 - Used FIELD_PREP and standard BIT operations inside qcom_geni_i3c_conf() instead manual shifting.
 - Removed unnecessary parentheses from geni_i3c_irq().
 - Moved geni_se_abort_m_cmd() implementation to a new helper function geni_i3c_abort_xfer().
 - Removed unwanted reinitialization of cur_len, cur_idx, cur_rnw from _i3c_geni_execute_command().
 - Removed dev_dbg logs which were meant for developmental debug purpose.
 - Removed unnecessary check nxfers <= 0 from geni_i3c_master_priv_xfers().
 - Replaced devm_kzalloc() by kzalloc() inside geni_i3c_master_attach_i2c_dev() to use
   kfree() from counter function geni_i3c_master_detach_i2c_dev().
 - Replaced devm_kzalloc() by kzalloc() inside geni_i3c_master_attach_i3c_dev() to use
   kfree() from counter function geni_i3c_master_detach_i3c_dev().
 - Removed geni_i3c_master_reattach_i3c_dev() function as default returns 0.
 - Removed goto label from geni_i3c_master_bus_init() by reorganizing internal code.
   Also used i3c_geni_runtime_get_mutex_lock()/unlock() instead of get_sync() similar to other places.
 - Added indent to fallthrough for switch cases inside geni_i3c_master_supports_ccc_cmd().
 - Renamed i3c_geni_rsrcs_init() to i3c_geni_resources_init().
 - Changed devm_ioremap_resource() to devm_platform_ioremap_resource(), removed platform_get_resource().
 - Replaced dev_err() with dev_err_probe() for core clock named se-clk.
 - Removed development debug prints for votings from gi3c->se.icc_paths.
 - Probe(): Changed all dev_err() to dev_error_probe() with proper log messages.
 - Probe(): Moved static resource allocation immediately after gi3c object allocation.
 - Probe(): Disabled PM if i3c master registration fails during probe().
 - Remove(): Unregister master first and then added Disable of PM as opposite to probe().
 - Removed I3C_CCC_ENTHDR support as it's not supported.
Link to v1: https://lore.kernel.org/lkml/20250205143109.2955321-1-quic_msavaliy@quicinc.com/

---
To: Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com
Cc: linux-i3c@lists.infradead.org
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Mukesh Kumar Savaliya (3):
      dt-bindings: i3c: Add support for Qualcomm I3C controller
      i3c: master: Add Qualcomm I3C controller driver
      MAINTAINERS: Add maintainer for Qualcomm's I3C controller driver

 .../devicetree/bindings/i3c/qcom,geni-i3c.yaml     |  120 ++
 .../devicetree/bindings/soc/qcom/qcom,geni-se.yaml |    6 +
 MAINTAINERS                                        |    8 +
 drivers/i3c/master/Kconfig                         |   12 +
 drivers/i3c/master/Makefile                        |    1 +
 drivers/i3c/master/i3c-qcom-geni.c                 | 1267 ++++++++++++++++++++
 6 files changed, 1414 insertions(+)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261210-i3c-qcom-geni-sdr-mode-support-7ecb3734b309

Best regards,
--  
Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>

