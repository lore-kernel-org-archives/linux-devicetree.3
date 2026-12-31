Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728850;
	b=QUh1B5f1wx14WqBy7iuk9k4+3mcvUGpAVVbeB7ZMtbY1wwUsljSzeFuaA3cAcC9VzhxA
	 4EaDNafcjbTTMbs2tpEujVD69eVZRzSHBCqLix7Cecg4CdizB2ZlIJP/0AYsryOYOivb1
	 SgH13Wq963QJ95WqGJk//oapBDraJLEJ1aZcTnr7buxiroYjjVnoPZmHAh6h90MV9kfdS
	 14cGWpbnGqp4htBhWKeu6XdnPZvmODusf++yA/ub86YEJHyeqI+CoNGfiiDL+uSr8wjZE
	 yaiyfq2/ftHHIid4lBJV9ZgQfT4Jz1iljPqH+D0/8gcjP09fkXkRFlK0Bm9I/2FlBPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728850;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dzCSGwc8Q30yvhUVw0pJPiyoNGuXrr5F1+YvOz2JNHs=;
	b=GfcEo9mT5TY7/dyWjeSOZzx0nwPCkrTHR2jo7kRFPYbjGAX9BdYKCYL/MTujd8bBhMvr
	 A5RR53oq5M7CDLQqbWYDVqQduZBSe8Hsf/Xkqh6FzuyxlldrnhgX0QS9yf/v5K1WOkRa5
	 j6yc0TudvQ5d4ZFQLtKJqIcELOhBTAo5ay+vVCStjOTqLftvyXdILelC2pXEufhjdYyl8
	 vYpWVECOQB31JPHeYXJGFtbzenJgMdxnx9rzTIh39MizmmfNqvYdYBe5VIrwtvD4iJBvf
	 uQloWLguuC6kxxOYvZLfDHJsydefpyPBLSReAXKEQVjUpJ60jXxo3lmYhkQZzE/YzwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eI3+j11S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G1u4GXf6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F81606A684
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27F81606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eI3+j11S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G1u4GXf6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCg09m2243728
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:54:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dzCSGwc8Q30yvhUVw0pJPiyoNGuXrr5F1+YvOz2JNHs=; b=eI3+j11Sxx7U42RA
	+1uI/QrYHR+CrGy/9GYq/U3Hlcl5/qLTL6qFO32rh70fTxQZqJdCpyzY7suXP9RR
	iZ4/YPNPg76CWvIVB/fYiC8fbceSLt37Ni1Jt8U+Zy++DcgqOOkcmvJ/EwbE76RV
	ducIfiuECZEiD8TnrP7wrMvPTMG7KRyC3YZ9z2cA6e0C/fUOCDlXQRiL7gucIxBF
	qspEttD6IyiTVuBqF1ppuwQjV767XhIZrh1SvutL3H/QMajAT4a0G64DCt7WKimh
	K6y09Ss7XnEENoyjeafxaJfh8+UFNm/1X9p3aBUsz/MvbFag5sneBPqs0t2cy4EN
	X2YUTg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1u5q0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:54:09 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9523d235933so1022682585a.2
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 06:54:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798728848; x=1799333648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dzCSGwc8Q30yvhUVw0pJPiyoNGuXrr5F1+YvOz2JNHs=;
        b=G1u4GXf6S76AZp0EeYOstBwm7WP2c3vvQ6PRm8qwS21F5pC/uUTWtLupb76UTW3wiD
         hlUAZlw0zEdsvLZqvD3i9yfi3FbyykqWCDHfx8r05mw4G1mjMmMZ6SNGDcr28HK05IzT
         sm49AMJBDFtuNxgm+DaXwmGKV8Xe8lNT2KxTSlNCJjnykA9TofewCwEScHsCFEui7DWT
         9ELLGhRzjYt0/xI16mqh7rP5nEBmdYuZ7NzX8BoGVDqaILQLKfAWFObzNLaibnM6c3e6
         DMgONlPTT4esH4uGSYNK/Bm/YVs6eDOdXlVt9BtXxsq4Npflo6ezE2cwpf9FPlJxZwZw
         BKsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728848; x=1799333648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dzCSGwc8Q30yvhUVw0pJPiyoNGuXrr5F1+YvOz2JNHs=;
        b=eXSSenbeaxxqgo6dUfzdp1ec/bxm25vYMkMl/sZweXtIHK8GvykYAPxnd06hvnixoM
         GGO8qlwbeObzq4uyDxCq/edyQQO6YrQhVt+isv+8PVfv4Wn3ez/pIbaJ2ittQw0ShiP0
         OcHpdzIvPyZkGJgpZyMbdpqhCERSrDbCFqnuhnv+Sys6VGSG/zrQM5gX8eI1jGdK+JGl
         fQnGBLXwzNEPvK9gv8/4zUFs5zwQwyPJE5x0yMCVGUQ3UAp2WRav9z8qgligrlGOMJ62
         m8eVUyc/ERtr0z3pBR2/YKhHUE6ODs2qGxsqlfJFVsXihT+Sq7F34n5+G1lzd8gluOfO
         f6zQ==
X-Forwarded-Encrypted: i=1; AL+hErGNkC/59IyeULWGjcU299xA6HgMi/WMTJqCtLHggUxwfwH6tC9Av5kYK9oSURPiMYP+of6sSJFRgoAd@vger.kernel.org
X-Gm-Message-State: AB4q+uH6dX6qKdrecFsr4cx1iDWgrgPLUPfcw6mpX2D1kbnMcPean8LS
	UlY8pzqpa+KvjJJK1dnGS+KNNBnH0gpGK1+i/mDxaVgRHLCTq7fs/UFmVt9bNQgal9/JxU4OSuS
	kPUfhH7s2L2ot5ugLHEDhvYgumMg1SXipqJ1ecwoJq2DKlYI+OdU/glUuwCwayqWPMBymkzJfP6
	c7xg==
X-Gm-Gg: AZFdTZf5G3nF+GUF5U5NgUWvc/P6RqY+a8WpeDPgJ3hZdqU2KiFofXU/44FuAn7RCT1
	84RyiJnBZUxnl3dLS74hvTNX79CxdnNArwMdf+HFJPzZrHRP2B7xdJEhxNoLzoo9xHT50K389BB
	1MgeiysTiyhMIhD/tFSct3i8VfTezN93qrzP2OY7rAJAj+WtS6nfNldV/GuPwqdtnVShEZ1R1Rk
	kqOwrsMViK7SHgYNGQC9tObQ+BfKYCIJkixZ9gFY9d0o18UN+/jDbQ/ikgs9TVdXQhzTl8xT2Ar
	jXmUXtYRB/lWDFrCG3HVRIh7l17jx06mYVoQzxE/ol/Eos8FzDClkND2EeSBE9wtBMpuZhaWnrY
	faEBfUoz62yJE+gRVe/l/NuRLEDlLVNj615iym2NcFduBulZHsHB3cwRTvr2BhCTsS1d7P1qmZz
	yKilTHrPeKUmXKJtanusMwx7iaOLHFRxnPCHzzNqVKHWLTVThr5Ai+z85v9W4d6sHjPpJGSKHP
X-Received: by 2002:a05:620a:2946:b0:949:60f3:1cdc with SMTP id af79cd13be357-95629a30f11mr5662431185a.10.1798728848503;
        Thu, 31 Dec 2026 06:54:08 -0800 (PST)
X-Received: by 2002:a05:620a:2946:b0:949:60f3:1cdc with SMTP id af79cd13be357-95629a30f11mr5662425385a.10.1798728847997;
        Thu, 31 Dec 2026 06:54:07 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c42e1ac8e1sm58426571fa.26.2026.12.31.06.54.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:54:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:53:53 +0200
Subject: [PATCH v3 3/4] usb: chipidea: msm: keep the glue device from
 runtime-suspending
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
Message-Id: <20261231-msm8974-hsic-chipidea-v3-3-dcf4819fa96f@oss.qualcomm.com>
References: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2462;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=TxhP0x49kAGnS5G1+gPQWsm6U/fJDCG1Ic/F8/z3kQs=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZZTrtdzN6NPY1iG47YHdB7cchac+bD0m2M98VTWEIi/
 uZe9kzoZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBENp5k/8Xc3Ka8sTglqPl6
 15HTbOpSpa+CWA90yBQt+3CIteGPmo/wDsU78r/7vn2falmmx8PudmZN8z7TR7GH+XYcUMqydgn
 T47+he5S9R5IvIzH9n0Tx/vC0OB6GzDT7Cfcv7N2w2XyD5i89DvMDVTrJ1+uexOfyu0aesGW5/F
 B56a/iFo5cUQXPyfv1kyc9dZhYt7o94ofbBkYe7Veyj8z8b6wXP/tP3VjsYYyn631uTZmlrLmb+
 TzWa55z2Lhtium7JQedpydsWb9/Ks/2n14nvWN55Re2vUuKOB40xbcgz3H3swXbxaep++2wvaOS
 PjUqenG1p/R8pUMtwp0977OLdJZdVEv7uluaNdQl76MHAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: AjCvDVQRBBuRlYNP1DoFi7b91h1_brr8
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b366c91 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=aEFnoTTZfSHi3EjCAAcA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX+x6Ws3nTBgAT
 6xaa4VxzealvDsnJHdPmrRBUKwoUl0AnoKR0lB7QQVuLswJmrcs7UztzWp+WZebBLbLfPgDgJbq
 PKfDpGO5sNhDe0JM2mUE4hd5kyyRAoAk3ztLIDWPDstb/N4/FapSNjfyh+ibUYFImZXYsduRzuU
 3l8nl4MfbgQkDOlIG5lIDrJR28KZy0TbqpZg9Vjmjrm0v/RGmns8LqsBh5n6/JpNQeTMQUv6TyE
 3SsgQ4D/GRlw+wGnuSD1AhN21eWu56hIsPo3PcefNrar+Hwc1hKsi3Od2ujgK6JjvBL1oR1e2DE
 NQYunQFbW9Y0uh7fvHzfn/R8XQdH7wK4VIU86wN+XwWVtU3tRrkPg0wifOxLRqlwKxjJcUxdhQV
 zbRITfp40SjczpF3q1VqF8P0xarGN3ygX7qFA6SeE12IWwuI7h8/BvSat6EJCdBGYBm939S56Ns
 iocwmwK0XyxV6GPmRKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX0pYeV8HXgIqJ
 qVEE2rckiV0JS7SINRYQWy2t982BP+gokLpTs/VibRL64qxaZw1NB5dz98Z7tKor/0s9w0MDRFs
 N8Gz7RHBKEXB1VCFaCq1V4oeD1ltqGM=
X-Proofpoint-ORIG-GUID: AjCvDVQRBBuRlYNP1DoFi7b91h1_brr8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310059

The msm chipidea glue enables runtime PM with pm_runtime_no_callbacks()
and nothing holding a usage count. The ci core child does not enable
runtime PM, as the glue does not set CI_HDRC_SUPPORTS_RUNTIME_PM, so it
never keeps its parent resumed either. Right after a successful probe
the driver core's pm_request_idle() runtime-suspends the glue, and when
the glue sits in a power domain - the HSIC instances live in the
USB_HS_HSIC GDSC on msm8974 - genpd then powers the domain off
underneath the running controller. The EHCI register file reads back
zeroes, an onboard hub's connect is never seen, and subsequent bus
accesses into the unpowered block wedge the interconnect, eventually
taking the whole SoC down.

Take a runtime PM usage count on the glue for the lifetime of the
controller, so that the domain stays powered.

Implementing runtime PM for the controller (CI_HDRC_SUPPORTS_RUNTIME_PM)
would let the domain be turned off while the bus is idle, but it
requires low power handling for the PHYs, the HSIC asynchronous wakeup
interrupt and restoring the controller state after the domain is powered
off, none of which the glue supports. Keep the domain powered for now
and leave runtime PM to be implemented separately.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Peter Chen <peter.chen@kernel.org>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
No in-tree device tree places the glue in a power domain yet, so no
existing board is affected and no Fixes tag is added.
---
 drivers/usb/chipidea/ci_hdrc_msm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
index 0c17c662c7d1..e6138c8c73d4 100644
--- a/drivers/usb/chipidea/ci_hdrc_msm.c
+++ b/drivers/usb/chipidea/ci_hdrc_msm.c
@@ -262,6 +262,7 @@ static int ci_hdrc_msm_probe(struct platform_device *pdev)
 	ci->ci = plat_ci;
 
 	pm_runtime_set_active(&pdev->dev);
+	pm_runtime_get_noresume(&pdev->dev);
 	pm_runtime_no_callbacks(&pdev->dev);
 	pm_runtime_enable(&pdev->dev);
 
@@ -279,6 +280,7 @@ static void ci_hdrc_msm_remove(struct platform_device *pdev)
 	struct ci_hdrc_msm *ci = platform_get_drvdata(pdev);
 
 	pm_runtime_disable(&pdev->dev);
+	pm_runtime_put_noidle(&pdev->dev);
 	ci_hdrc_remove_device(ci->ci);
 	clk_disable_unprepare(ci->iface_clk);
 	clk_disable_unprepare(ci->core_clk);

-- 
2.47.3

