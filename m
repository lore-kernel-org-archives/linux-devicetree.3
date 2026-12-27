Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360296;
	b=JNPrAiXulvWCvnlEBMwbAmC1jXbfn/nufWOWnk/rqFjpyqPdf5ryxmRXKdW1bdL/HMci
	 StWdUci6pqizVUI3E5nVSwuou/xDM9dADjki8+MYIkN6/BAElro1I2N+iiRFD3rvZzq7M
	 2aS1G4I0YGWCFbKuWTAtrw3To2e2uvwuROt8o300vqKvKVYfTWsiAesx0SH0bBln/XmWI
	 VZXugBYtnXu/WwcJ6UdRGn5PAqmD3olex877hURD/CLfOEVJ+x52CU5CJtDWZNYa+oYst
	 kzxiC6GvyPVAoAZ4zpVVcgHkYTiYWzxJ+KdVT4bYFZnT8LEpoxdh4IkSStpbbUBi1Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360296;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KH1jSmKQvAZX0br9XjgZKwzUQ2TqNcGrt7xB+shV6lo=;
	b=GzY1G1wN9vacCpoG7CR14BkK4vaLizDvbB6pjtaIufcegsdBX6E5+hNBA0Pbf1qcDZ1O
	 0pp5P40aN4phj4I09xcCyBV0U4yr7WCO2JwFtS4eF5fy0iAdMCcpVIsZdb4Wqx1gozZVx
	 zC73Giz3FuX2EvJscu+bHvtI+3LkwTU0hD1sLDdReeOZnlc6Seegl/ER4IGvRNSXyZRkM
	 Aw5Vuj0vJJywNUMc95BaOfE0r8S0kEQRCB73rF/6D6uB7pwkRZm30tW1DYF6sVKqUS063
	 g13+GuLTDdhUBVdRGvy+XLi1rc8mFMAG0JQUli6d7bMDp5NSZK5NUD8kpXh3leawcxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fzi02Hg9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yr0jokg7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1321606A321
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1321606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fzi02Hg9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yr0jokg7
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7vRcA1747745
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:31:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KH1jSmKQvAZX0br9XjgZKw
	zUQ2TqNcGrt7xB+shV6lo=; b=Fzi02Hg9LBtkKF0XdvlYLfOSb0Y6kZo5sYskbY
	xiDG8heprLCYBppZSfo1bjozB2zJzYi57hrkAkYiFfE1OQRk2wYEbJ8DVPI53AdG
	7RzEsKy1NRw97U1dWdYWqMMHOh5HnTgYPFloiBSCYKn3hzVzhZSnbU4o7dYgDN5x
	3fdabNpXP3MiSSAZh1Y3j6y428DbrxWCdWAWPsDazsTgP+59ikJ08v1fxg+c5vjQ
	GXqnun33DJDtvjEmFyN+urjrTM/rruwcld0rPxR5UOo/1+FmoUkBgVk3iK8fACth
	esAW4FKpyiM03UjMItScuHNxDJvhJYs56LCJAaHK2XfvZOcA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6rjt1v7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 08:31:34 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9545d18b186so254852985a.2
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 00:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360294; x=1798965094; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KH1jSmKQvAZX0br9XjgZKwzUQ2TqNcGrt7xB+shV6lo=;
        b=Yr0jokg7WUnm1ttLSsK0K76iGSskUBUezr7MKxqgDGadJIhtufd6XcqnTZP+jhkqpc
         YTgaT3WG1UXz1vj+zrGQJMBb/0rgVf4H06UYJUDRANV1Rlhz7ngTzFWVz9YzWdCqleDb
         Jj8bTOp8/0KSHGK65FDyLWSKdpVWAA9PJtLhlv603XXNzZ4DcYKTTg9rI0CpI/0E1ymb
         jYTHHNXVPxCn7AOqVBv13vdhyKbCtd+VKuiunyjmmaElWi1mYBwJWBu1cn8aRCVaIcUN
         AIAli4E4K4Jm9HZat0KW7h+aFUoyN9LEhqRbhBG0jK+lA7SBH4zHLld4C3DigX2WJ2Na
         x2oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360294; x=1798965094;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KH1jSmKQvAZX0br9XjgZKwzUQ2TqNcGrt7xB+shV6lo=;
        b=Yaa7JSN6+krGAj5CmeQYv/y+XjGRLdkr4RaBOYbfgN/7I0KT6+Z4lSmoUMxHHJXaxa
         UJunaexyGz5cQDr8jsn6wVxZATyxAzwp/X+DEso2M5GtgsYOwj/Fxb8pYzy04Uos4zRD
         A/GeISis8IHKSipQDvmFBoiwEVr5XGSSCdQbObC1NGdrxjSLs4cYmSRTs1hPx5u/vKAU
         HVhRN2C2d9/J/XAHxlRtaxHDl5csGuOrcfjsr9c3is3YLwY1jWbXJcF/ZTnNfVsIK5YZ
         k3cXYbFmnrD+/hA3KMH/FuTyEUtGZpoVkbEVZ0oYS26zIadKg6MJv4ayyWO26a4fxmUw
         PNJQ==
X-Forwarded-Encrypted: i=1; AL+hErFL5oUIl0sUt2QIUVueL3Bmst7wDoyu5WjlVdpVctOta3bD084oKDFvlQc596jCJjGfcYWW1/CUe0mk@vger.kernel.org
X-Gm-Message-State: AB4q+uG64gyxOXGl+9QzcggilcXJRsZ1qauWhrgP8WXhW70UBredbpig
	oipj5ge5amkCbJEny3TB0NSkGypkgxeFBVmzpnDr64Kp9fbUDWQLZIy1VZvRwNBZFEzpc0Bjunb
	0zZoXdGUhm5M7RUuxSsyyBYz3WEtVaejLQVJ+HVJOL4XP30iAaTSIADrpCyrdcs37
X-Gm-Gg: AZFdTZfdsckb9OfsZ8qXzKIzoWBfNvHs9ztquXGk851RtxHAS+VcdM5nGAePlMjn8jm
	fLlwjCQ8lvujE2eD/1lRx8Ra39o9SSGGAjDrAKG2GYrzaqfvJX9+eaykejg3AiXM4t2DommacDo
	t8d01DcbfD3HvjhNrOgyhT+tYwxNjUaCiwlI721RrJzXs009YicV701jC2muMAgPcVHpVTe9JX5
	e5WkNU4aSX1uxktteWqJSk+kWpb6og0FNCNSegGPIj/THPTY7QmbT1O5APGvhkpa2GnDZv1MD+A
	oNoAmx5oM6P+6fVnGWxJWKTef6g864tu13rM+z98h4t+HOtvssiwpcQOUWfEvOweTlffetypArB
	pwuAwMlMZ6iFgYb9SWho3KOMTso3QzLp3MUlFF3JGpFt9i9P5lBHeNFKRz2J9Rjdbr5qjFkwsye
	cTROwsyyVW7MujPF3B/kQQS0sDV0XmsTo5KPGyalQ+0sxyskl4NP14GBHP/so6CF16niF3TEGF
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id af79cd13be357-9562c0043f2mr3137629885a.81.1798360293789;
        Sun, 27 Dec 2026 00:31:33 -0800 (PST)
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id af79cd13be357-9562c0043f2mr3137627485a.81.1798360293363;
        Sun, 27 Dec 2026 00:31:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/5] Fix the SLPI fastrpc sessions on SDM845 and SM8150
Date: Sun, 27 Dec 2026 10:31:18 +0200
Message-Id: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIANbMMGsC/23Py27CMBAF0F+JvK5RPH6lrPofFQs/xsUVIeBJI
 irEv9cmm1ZiY+lK12dm7oywZCS27+6s4JopT+ca5FvHwtGdv5DnWDODHowA0XOK46A0p9Mlc+G
 UgaS9TQis/rgUTPn21D4PW6bFf2OYG9Eax0zzVH6e41bReq/lVfCee9Ob3jtv5OA+JqLddXGnM
 I3jrj6sDVjhL2H/E1CJJILEBGCtfH9BPLYlC16Xevm8bc68I+StlOd9ZxX4oH2FBEQV3GAiyqh
 0ClIqawchJcSoVcUev1liXedOAQAA
X-Change-ID: 20261210-sdm845-slpi-1a462f5b7fe2
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3798;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=alPD0FecJVSKxh06Iu5cN1eb8QNTr8pOSuKvgLFJ2Rs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzZvBYeKiM5+6ixnezCbURti2HUuxQC21kKR
 fG9SR5wtc+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM2QAKCRCLPIo+Aiko
 1Q+9B/96TYxXBazcRqIUckWxs8ZguI1z53HD36elZamMK/r0ttqvab1qgsItP0Hsu5k971vUKl/
 7MqmSwCP9zVJMrgdAUnNFTZIje3ukDyiuFAVMOKtLjhYrF0ro8/gfZWn/svdzY0VM/GwYtrLWKH
 +J2pslLGwb+fLE5luuQTELcTcrwO9zYPM6hv0kfB6s19KLjSM7YFyvHlIrtfnqgw6f5prvlpRv+
 xgMt1DL1kPY99k7BEb60jnZAtBMvj/EE1BWjV7XX5Jtyj36XBTLi+HkaUbC9n9557HsZwmbWabK
 PE78RfsBH/wWWqmRtfTBd+Qt7XsM9uN+2hGdqiyPZ9P+hNtd
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfXw6NDgnACMsXX
 48f+/GI1agmtPFYVwTemsK+Gm1D8auWKkW0jrCLhtUZjPdoyYw8LpkSSdPRl2u/x64Vk1O8rPOE
 8GZmHNHU/WeNLsynOJIYUe+6mFjkue0=
X-Proofpoint-ORIG-GUID: RaLbef8DDYuQM0cvidlPHOELvPgGvWYM
X-Proofpoint-GUID: RaLbef8DDYuQM0cvidlPHOELvPgGvWYM
X-Authority-Analysis: v=2.4 cv=DYGCOftW c=1 sm=1 tr=0 ts=6b30cce6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=hVsSW4xiX6f57oF3qx0A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX256q68X9XVKT
 Q7Pc7rakjHnvEEln8i6U/BiB7Z/K54/FlQGNn6dUiMYGaDFOKOVTQeAmJgOk1RPnKpfzrHbjHJF
 dK46VapbWEqB+geyTB7oIzxa9TRoIiHxjyWnYBmas374b2jsoSS6qgEotElThDZF36VY68B5xhC
 rjrX7nSSQCVjEBl8F/rPpx/eZrmMFpSdrW8X8Wxq8Zmc7trd0+bOjwdo274mxJHIcOBVeIyyQ2t
 jGqyb8pFgwShbLOc3CPBVSu1vNUtG6urrNp3E1uVG9tg1M9puLdcBOvEb/RGseFTSbq1GZg7F+G
 yMGFEn+BMJre4w1PyzfYq+7rNBVeqKyE9SDLoGoz+NABMxwIQaVIMdjlNqp+zbpPZoOs+ZAPCpg
 wiOBpJlXv0M70tLO2BePBYE0TI/WHjtBXvjmwNYOfl+D8QLJQqu58mB4yg7MPUMf4M7F0htuymR
 Daw5Z7XT9TA0oWUEGMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501
 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033

On SDM845 the SLPI fastrpc node describes a single session with ID 0
and no iommus, so the SLPI reaches memory on its default stream 0x7a0.
That stream belongs to the hypervisor and only maps memory assigned to
SSC_Q6. Any buffer outside the fastrpc reserved pool is a fatal SMMU
fault, and the SoC resets as soon as the sensors stack passes it an
ordinary buffer (e.g. on RB3).

The SLPI does have per-session streams 0x7a1-0x7a3, selected by the
session ID in address bits 32-33, like on later SoCs. Unlike the other
DSPs it does not strip those bits, so the SMMU sees them as part of the
IOVA. SM8150 has the same problem. Its compute banks are already in
the upstream DT, so every translated SLPI session faults there. Patch 1
makes the SMMU driver offset the mappings of those streams, patch 2
describes the SDM845 compute banks.

SC8180X is derived from SM8150 and uses the same SLPI streams. Patches
3-5 add the SC8180X SLPI in order to be able to validate whether SC8180X
follows the SM8150 issue or not. It doesn't: on Primus the SLPI works
without the offset and faults with it, so SC8180X is left out of
patch 1.

The DT patch depends on the SMMU patch: with the new DT and an
unpatched SMMU driver, every translated SLPI session faults. Please
don't merge patch 2 before patch 1 has landed.

---
Changes in v3:
- Rebased on next-20261221.
- Compute the IOVA offset through a new arm-smmu implementation hook when
  the domain is initialised, and refuse attaching a device which needs a
  different offset (Sashiko).
- Renamed the helper to qcom_smmu_slpi_iova_offset() (Konrad).
- Noted that the SLPI firmware stream gets no offset (Konrad).
- Dropped Abel's R-b from the SMMU patch, it changed.
- Wrapped the LCX/LMX conditional of the bindings in contains (Sashiko).
- sc8180x: QDSP6SS size 0x4040, one name per line (Konrad), fixed the
  commit message, explained the address, dma-coherent and
  qcom,non-secure-domain (Sashiko, Konrad).
- Primus: kept the fixed SLPI carveout, TZ refuses dynamically allocated
  ones; explained why in the commit message (Konrad).
- Link to v2: https://patch.msgid.link/20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com

Changes in v2:
- Rebased on next-20261217.
- Replaced the fastrpc IOVA window quirk with an IOVA offset in the
  SMMU driver, which also fixes SM8150 (Sashiko).
- Dropped the fastrpc reserved pool and VMIDs from the SDM845 SLPI
  node (Sashiko).
- Dropped Konrad's R-b from the SDM845 DT patch, it changed.
- Added the SC8180X SLPI to check it for the SM8150 issue.
- Link to v1: https://patch.msgid.link/20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com

---
Dmitry Baryshkov (5):
      iommu/arm-smmu-qcom: Offset the SLPI IOVAs on SDM845 and SM8150
      arm64: dts: qcom: sdm845: Describe the SLPI fastrpc compute banks
      dt-bindings: remoteproc: qcom,sm8150-pas: Add SM8150 fallback for SC8180X SLPI
      arm64: dts: qcom: sc8180x: Add the SLPI
      arm64: dts: qcom: sc8180x-primus: Enable the SLPI

 .../bindings/remoteproc/qcom,sm8150-pas.yaml       | 16 ++---
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts        | 12 ++++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi              | 68 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sdm845.dtsi               | 28 ++++-----
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c         | 31 +++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h         |  2 +
 drivers/iommu/arm/arm-smmu/arm-smmu.c              | 33 ++++++++---
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |  2 +
 8 files changed, 163 insertions(+), 29 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261210-sdm845-slpi-1a462f5b7fe2

Best regards,
--  
With best wishes
Dmitry

