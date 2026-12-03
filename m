Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796286073;
	b=AeIQVu0/6x55bw+IotqfpEZJzDKDLZIQuqlOctElSsLdP4wAJR+N80xj/wXVCeuFHh+D
	 Roa4csa28QcaIkNPpLZE+EXlot7nlLEgBqEu6tmy4rX0hcYUzCRsECF3Y+PO0yKACnpuY
	 kKk1gAdcPTd3AHZatgWgcqrwm1E9JAj8gF/TnO88szhVkblTsHyR5doYjporieEylRl11
	 8wVM2CG9zQJY/bRsl3zdi9o2VmgzcrbIIW8KRkdbl0h/iNbxQIban50+D5qUKEIw77VUq
	 k+SqWuVdeQY/t/kMCKovXqm991tvX5Lgv3WHvwytmx12Eb7vvfGk519tkxpgKtjuBeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286073;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5ZKA2pg+sIz0iwa3NcZ3jB3HKqfsd6edNUZgm5gcEm0=;
	b=ZNZ5oIa4X3IVrqQ4DE7Yv+MA5Kd2D8YFQrHQtqvYKPMkR5UGOxW2sGuNnhqTfvPX/yVQ
	 Zetoo7TnwFrRfWnydr3MXWpM1aEYwYcVInfVT6EMXvgIYbzxSukBGOulfs2gNtWg8fBEu
	 2oL9d6V2FF+Y2YcxX4okMdToNJDIqMZDtNHsPE+znM2Qv3RQETOzAi0SUHo5C7BoZ7loX
	 sYnwVLdsI9G7J6IFwQwP+/tJlcClI2EjMEuMtqKMTKtoxCidm/uQg9e3saFKU9kKnjEDm
	 DM1yYvtIB/Ht8Rob8+7nPYxyTWKvM5QNUUc3/pYE6woiPBxVF+ZEjRKKDKYBo4CStQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZXkZ7qH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SPe2XEZ+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE72A606A32F
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 08:21:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE72A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZXkZ7qH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SPe2XEZ+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B36juK62837686
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 08:21:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=5ZKA2pg+sIz0iwa3NcZ3jB3H
	Kqfsd6edNUZgm5gcEm0=; b=pZXkZ7qHaL73jw8p6sc4IYgiHkfCpL8kS2ZI42vI
	BTrPiglN4J7EF18a0sNMxKPbqFOXIxsiszNrcjp/ByihPS6XNqyxE/RvV1kqkUUa
	sa3f7l0TfdRjeErVYnJsBaOm/bHungoWeC3P72QK2tCLKv3pa2x0KTkbZkgntpP+
	9uX8lPC4bCCCFH5IdIif1/VJaKNOOurpH7YekdUvnRXpxyGe9dE3IzRDjo3Jbkzv
	4t3M93348rmdnRm5KBJxkTkhX+DVTZhVPhqsgxkekYEqJ7JECO633/YIvqzji8pA
	9NpkR4vNikuCoG5LZRYlAwY94vHCQ914eV3qMCddP/xi9g==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y78s43-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:21:11 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5b37993ecso10801889c88.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 00:21:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796286071; x=1796890871; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZKA2pg+sIz0iwa3NcZ3jB3HKqfsd6edNUZgm5gcEm0=;
        b=SPe2XEZ+O8VvRSQ6HRM14TFnsd6S3dYifmaqgO7EJzI8l9g0fl7pGRdbl1JltTWe/g
         wJrGLzfS0+tdmNjEsMYprGc99KNTVRYkymlCcyyaz7O6xZfk29fzwXbg7QRv3V0clvSC
         uEHQLzNmK08rjbcTyvOoU30esrgNH6mUnNa9vcx4oP+IXzCR95olI6EXcNdJEA+ieFTO
         oTO6Znm2ch7FPSJvPHkg2JZ/zjrfqWnIiqDPZz1/Zf/oEcyqjFfypHZLtqg42nk7TpR/
         7EhptlnrCuRu7DS7uaETAxixdC0z/FUUXyPb2omMUVu+lTRfdB5aPTC6nFX93z+SvQnk
         PYyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286071; x=1796890871;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZKA2pg+sIz0iwa3NcZ3jB3HKqfsd6edNUZgm5gcEm0=;
        b=WrBRnYR9v8pwUnUJzY5LqOqx9RElaMk46YNfXDIC5YLwzV90K0m7WCcSl0aFxj/DKu
         vcPKcoIk5iEWetTXy4NGjKt7HDnxJ39n3HezrJNiO+IlAT/vR8VI98OPpzkOBwfxaQbP
         7TlctvXddqeFdClNxpGQtq9mzVQWkknvZQjsAPl/pVhnCGhwQv5MA1yOYHZx0P88z6RT
         KnyKqt3kOE1hMuIkyLFOpqffgdmn7s7kfNDB4jtVe08nmwH9i2UoLYOOcYEVjvGNdlr8
         Scag149DSBb2BnwzHYS/yT3BD5Q0H6a2wQKSzkE16qVmyWcUOMrzvkxQBXLBYF1M+OVV
         kOWg==
X-Forwarded-Encrypted: i=1; AL+hErFKP1zMTm/m1E7UMgXOMZZ41gzhjTlHXVSB+9JmppK4AnniJDFgz2YZm07jxm7PPneCQl4n6Sxa5UDc@vger.kernel.org
X-Gm-Message-State: APuU4Z+3YQmGNp69hjQA/6pgH7bSxt886JtwE8E3VYKMcvJVA6bquhoH
	+nbcYaopIQVgoPmRuMRx2oS7ACGKEGAX/bUnYzYLQe/by1Jdhie0TnPAwyJ94Qb6LFCh0Wu5AGh
	gipt8zWxljSvdqtZboWXSiqEYkPSIgXeM4jsJUg1gkywRFBRSRdRSJisBjWCrij+2
X-Gm-Gg: AZFdTZeMp8HE/mdiRE3Hwss5h+0+3ehf+8x8nguKDF9AX5EKXkACbHwiHlPOjakl8Pb
	gIBNpyUG/eu1dM95i58nFKCx/aySKkwrDXmBiD8KHfz+RSM0UzD/gU7RcXDxVaoXCEO/o7iP7na
	d3zRTEfO/QRnKCbhn6sSBYXsoxc0bPkbUMQKfoK0JXOIOCKIk4mw5zngZbnU+w8GtO1S+a6LHHj
	HSAZ2u15zS6B86wKchJn5qk7T64kTnNJW3rRtOOlugcDwyaC7hwctHBo5t0qMXOW//KEeE3Hia/
	shZKW3fCUIr/aT66wxicRo1ll1fgI03mmj7jVsMkcg52cpr8Fv9WbWbaCxtoGubPIppj1WIJDDf
	GIZR2eKaVPtaSdWJzBzq2E3zt6/nsLykPg0DsTLCiMKc6+QLMasveqfeFFOcFQPnFzrbwE5QSZw
	6/l2J7EgmtOa/ciCRskm1VSw==
X-Received: by 2002:a05:701b:240b:b0:1b5:c1c7:6a4a with SMTP id a92af1059eb24-1b5c1c76b44mr5889482c88.25.1796286070637;
        Thu, 03 Dec 2026 00:21:10 -0800 (PST)
X-Received: by 2002:a05:701b:240b:b0:1b5:c1c7:6a4a with SMTP id a92af1059eb24-1b5c1c76b44mr5889453c88.25.1796286070070;
        Thu, 03 Dec 2026 00:21:10 -0800 (PST)
Received: from hu-petche-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b55684c85fsm157759766c88.14.2026.12.03.00.21.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:21:09 -0800 (PST)
Date: Thu, 3 Dec 2026 00:21:07 -0800
From: Peter Chen <peter.chen@oss.qualcomm.com>
To: Joonhoe Kim <26rote@gmail.com>
Cc: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org, heikki.krogerus@linux.intel.com,
        abel.vesa@oss.qualcomm.com, abelvesa@kernel.org,
        wesley.cheng@oss.qualcomm.com, krishna.kurapati@oss.qualcomm.com,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com,
        neil.armstrong@linaro.org, val@packett.cool,
        balaji.kalkonda@oss.qualcomm.com, tvlad744@gmail.com,
        effeffe99@gmail.com, prashanth.k@oss.qualcomm.com,
        yongxing.mou@oss.qualcomm.com, tapas.rana@oss.qualcomm.com,
        vkoul@kernel.org, linux-phy@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, linux-usb@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        jack.pham@oss.qualcomm.com
Subject: Re: [PATCH v4 0/2] usb: dwc3: qcom: Keep USB 2.0 working in
 DisplayPort-only modes
Message-ID: <axEmc_IxQd70AERZ@hu-petche-lv.qualcomm.com>
References: <20261119124558.1548-1-26rote@gmail.com>
 <awT6qwRVeAuPRBth@hu-petche-lv.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <awT6qwRVeAuPRBth@hu-petche-lv.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfX8HBsaeHDrgfo
 vZK8TfYwA/GDwQXSibePSr8B78bbIz0Ty9+YB7m9xEiSCxghP39nkauZOClsShaVognCtCNDznR
 X2ErAb5dI3mr4SgiEEP29p05Mbu4pOF7Bh2Wn+Xlhh/T3HSkFZjd14fopQljXBLHNk7kuyLL9cn
 3WzTQ2HEIsy/CiuXDF63LRSEP3LdzFH39whzEokqTtsT5wdSVnn8XO+UYnjbfVxaFDGNnNwTIv4
 ztuqwTlcRVmpL0W0584xROduDTuA/sKNHOsZfhTYMjNUBD+96GF9Uxst0w8SBMDi6yCRC9jj/Ir
 n67qd/2lkv5F4geaFx0HMfrfXbnWxCtMW4Gq7TgQyTWShDEKpai+4v0xQPOfRr7TEPmhlrg4hNY
 apwzE6DMiUvKXA4emauUgtOUswiAjHfq/4RXEz3jN23MnIeHTf7eRGTGWqlkOEE9oCMXW5wlGXy
 oJpEgOulsKeBe04LLgw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAzMyBTYWx0ZWRfX6afQWvpjpA4l
 vwQLTxjnRbNPpemux+qTXLHo+kKVIKkQjkbUI36LyZBziFUPL4CTip3jsKYXbOjmf7aO5OtKRlh
 OprlgyiS/E648E/LpdeR+cpXkc/uVCo=
X-Proofpoint-ORIG-GUID: gIeBHt9R3P8QgvvDMtv8ca-f6q3dAIYD
X-Proofpoint-GUID: gIeBHt9R3P8QgvvDMtv8ca-f6q3dAIYD
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b112677 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=QX4gbG5DAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=jp54ifPz931SL2GrCewA:9 a=CjuIK1q_8ugA:10 a=vr4QvYf-bLy2KjpDp97w:22
 a=AbAUZ8qAyYyZVLSsDulk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_02,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030033

On 26-11-23 18:47:07, Peter Chen wrote:
> 
> Thanks for explaining the trade-off in the cover letter, I may
> still prefer that the PHY notifies the controller is better, for
> the reasons below.
> 
> - The controller may not know well what the PHY really did or is going
> to do:
> 
>    qmp_combo_typec_mux_set() has its own policy. It does not
>    reconfigure while DP is powered on, and it skips the switch when
>    the PHY is not initialized
>    (drivers/phy/qualcomm/phy-qcom-qmp-combo.c):
> 
> 	if (qmp->qmpphy_mode != QMPPHY_MODE_USB3_ONLY && qmp->dp_powered_on) {
> 		dev_dbg(qmp->dev, "typec_mux_set: DP PHY is still in use, delaying switch\n");
> 		return 0;
> 	}
> 
> 	/* The mux still receives Type-C events, even if all PHYs are uninitialized */
> 	if (!qmp->init_count)
> 		return 0;
> 
> At above cases, no switch clock from PIPE to UMTI is needed.
> If qmp-combo calls the controller right before it tears the PHY down
> and again after it brings it up with the new mode, the controller does
> not add wrong or useless settings. It uses the UTMI clock while the
> PHY is being reconfigured, and goes back to the PIPE clock only if the
> new mode has USB3.
> 
> - Once DT ABI is added, it combines the kernel code with DTS. It needs
> to maintain both DT property (graph) and kernel code correctly, eg,
> it also depends on the layout at pmic-glink node. If using PHY notifies
> controller solution, it adapts for all related SoCs, and no dts
> dependencies. 
> 

Hi Joonhoe,

We may want this feature to move on since it is important for USB/DP altmode
application. The similar solution at Rockship seems to settle down [1], there
is no more comments from both USB and PHY maintainer, would you accept
the notify solution from PHY to Controller? If you accept, do you want to
implement by yourself or could accept that we (qcom) implement it? Thanks.

[1] https://lore.kernel.org/all/20261114-b4-rockchip-dwc3-rockchip-glue-v19-0-b79fb5f4b42a@collabora.com/

Peter

> Thinh, What's your opinion?
> 
> Peter
> 
> > 
> > On Kaanapali the PHY becomes a mode switch with Balaji Kalkonda's
> > DisplayPort series [2]. The controller side for that SoC is a DTS patch
> > sent separately to the Qualcomm tree [3], and Tapas Rana has sent the
> > same for Glymur [4]. Neither should be applied before patch 2: once the
> > controller node has "mode-switch", pmic_glink_altmode defers its probe
> > until dwc3-qcom registers the mux, which only patch 2 does.
> > 
> > Patch 2 is on top of Filippo Falezza's "usb: dwc3: qcom: Restore UTMI
> > PIPE clock on resume" [5] and reads the selected clock back from
> > QSCRATCH, which loses its contents in system suspend on SM7250. [5] is
> > still under review; patch 2 will be rebased if it changes.
> > 
> > Patch 2 adds "depends on TYPEC || TYPEC=n" to USB_DWC3_QCOM, so with the
> > arm64 defconfig (TYPEC=m) dwc3-qcom is built as a module.
> > pmic_glink_altmode then probes later, and a monitor attached at boot
> > depends on Yongxing Mou's "drm/bridge: aux-hpd-bridge: replay last HPD
> > status on hpd_enable" [6] to be detected.
> > 
> > Tested on a Lenovo Y700 Gen 5 (TB323FU, Kaanapali) with the series
> > backported to a v7.3-based tree that also has [2], [3] and [5], with a
> > USB-C monitor that has an MST hub (two displays, DisplayPort over four
> > lanes) and a USB 2.0 hub. On each of 5 plugs the controller switched to
> > the UTMI clock 1-2 ms before the PHY switched, back to the PIPE clock on
> > the next USB state, and the monitor's hub enumerated. After each of
> > three s2idle cycles with the monitor attached, both displays and the hub
> > came back. Plugging the monitor in during s2idle woke the tablet. The
> > mode arrived after the glue had resumed and was applied right away,
> > before the PHY switched (once with each clock selected beforehand); the
> > path that applies a recorded state on resume was not hit. A USB-C hub
> > with DisplayPort and USB 3 kept the PIPE clock, and a USB 3 stick on it
> > ran at SuperSpeed.
> > 
> > Changes in v4:
> > - Patch 1: add Reviewed-by from Krzysztof
> > - Patch 2: mutex_lock()/mutex_unlock() where nothing returns early
> >   (Krzysztof)
> > - Patch 2: leave the probe code as it was apart from the new argument
> >   (Krzysztof)
> > - Rebase on next-20261118
> > - Link to v3: https://lore.kernel.org/all/20261112113838.506-1-26rote@gmail.com/
> > 
> > [1] https://lore.kernel.org/all/avZ7-Ax-_VwcJhYG@hu-petche-lv.qualcomm.com/
> > [2] https://lore.kernel.org/all/20261022-kaanapali_dp-v3-0-b5ae8e6083c3@oss.qualcomm.com/
> > [3] https://lore.kernel.org/all/20261112113921.1143-1-26rote@gmail.com/
> > [4] https://lore.kernel.org/all/20261117113834.925310-1-tapas.rana@oss.qualcomm.com/
> > [5] https://lore.kernel.org/all/20261027-dwc3-utmi-resume-v1-1-ca9f0aa65783@gmail.com/
> > [6] https://lore.kernel.org/all/20260803-drm-usbdp-preboot-v1-1-2539b362be00@oss.qualcomm.com/
> > 
> > Joonhoe Kim (2):
> >   dt-bindings: usb: qcom,snps-dwc3: Add mode-switch
> >   usb: dwc3: qcom: Use the UTMI clock as PIPE clock in DisplayPort-only
> >     modes
> > 
> >  .../bindings/usb/qcom,snps-dwc3.yaml          |   5 +
> >  drivers/usb/dwc3/Kconfig                      |   1 +
> >  drivers/usb/dwc3/dwc3-qcom.c                  | 150 ++++++++++++++++--
> >  3 files changed, 143 insertions(+), 13 deletions(-)
> > 
> > 
> > base-commit: e8017d29067fd1310a65c3494ce1a1b492adbac6
> > prerequisite-patch-id: a793fca7329dac964c21459f8d7a8b003d36d84d
> > -- 
> > 2.53.0
> > 
> 
> -- 
> 
> Thanks,
> Peter Chen

-- 

Thanks,
Peter Chen
