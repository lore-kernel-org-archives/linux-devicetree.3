Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585671;
	b=n9pusNFvwn+TmuLdSm//u9XC/VPnBiSEOPkJ/B55Z+tP+Im+Tr4+YE0/pWzk3V+eEm45
	 rFs8+Qubc9aBAtifgCnWH4QgLnwb37+g1jLFFYN6bwDNsj+ByK27v8KP/oGs8/YFg+Ktk
	 2yyYhBExc9ryD2VlprEr67YQ8qVEKrn1YCyrOBai5LIKBwGmuRDyDPjGD7VHDXdwjt+jb
	 wR1+N/gLRp/YtUlHpHingKIA8yFUHSYomUfrCnwrszSzOzAt3khqBwBmfJf8v0aEAFvcn
	 5c3U0PMszWX44x/bVIpvP7MKxvBeyyhRS0sQYRqJLsmQXKU1ggZ5Ky5TIPD+YNCDgnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SSxuOL6oWmQxYA3fG7tQHvSrD+jAx6QsRzzeYF0u2/s=;
	b=kH1DyXedwpdCXeauM/rBlXaz6feHxqo98iqVypBYifiv7YET+kuJyZ3WFCvO4AJhOYa9
	 FHNPGNrWKFERGb796xSrK8m5jI2exJ0vQnYf16fW7+8XCJ3KP7zNfJZET43G2/45L/wsI
	 wqWXLxqhHR1j4qWDtB/OkHqE4hFXUKSCCsrAEjtfCKhzdhniwwUcRHBB6Fb10J7b8NW1q
	 C9Mago0dKaCvhFcGKtdVMZ03W85D4RW3IWB7eQ5IgoEbSomRw7hYssBv5dz8655Ptl303
	 Nr5Zzp438+ylkAdB3ZrQDBQZ3H2JJEjETEykfk/9he4WZxQaakjwAU856WAEssj6eWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdfeiJRe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iY50033b;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FB7606A334
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:21:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FB7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JdfeiJRe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iY50033b
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QKAS2017169
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:21:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SSxuOL6oWmQxYA3fG7tQHvSr
	D+jAx6QsRzzeYF0u2/s=; b=JdfeiJRewWrcR8FbVjVtU93XEll0LU322YHgO+UM
	6PlX2LwLjKSYZPs2dqzUTtw9F5pBrFKQeaOKKn3DQ+yLGa4iriCgm1cgfq5Tavee
	tzECz9spqQhmyisnUJLdGnzSYSDVJ1Jm6Xp/tdGXgqCc+LG+Udhd3z2UUuTJb86E
	ZIokpnZKbsp6flt3YCg4zr2PZGFfiZdbl4oT/A3GRy06shcitfmpgNUHykhdlhBj
	3mG+vs/uQjl5EMDlkNItqakVx4N5qUI3fprIPoiJIIPLfgxS+fvg7cnRDTNMcBmv
	CnRiu1FTxIq+bGaBit1x5L3Z4HfPmQF8PFf7OPmcfTJWWw==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aax7h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 09:21:09 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f08491d837so12272835ad.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 01:21:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585669; x=1798190469; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SSxuOL6oWmQxYA3fG7tQHvSrD+jAx6QsRzzeYF0u2/s=;
        b=iY50033boibYrq+QrP0gZjXEoy+RLnkqt78uE3R+zJBBD57Wckmxu+pawgUbX0KXHl
         2pTWvWnwpjZ2GqBj8gpMYWbVAME3GLrCrbPF8mklEvQ7EJOljBxfzQpIjNSACGMNj6lE
         hj9YxIVrDHgHxO+Nc6uZxyH9MwZ4m6oemDVFnnp+khkzobOvBbenAG1CgonwpXAEK2si
         pM6hLmsCYGH0sqUiwqdnmf2aMSXp8icvwYvP0crHoWguiOoDCJ+amZ0qTF1zKw8BLsPU
         WmOMgEQ1YnB9tUTxqDqlHhwN+vAPYaSc222Uka5J6xmxukOg49KmKKQ+oJ2JCnyCnmWK
         XdVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585669; x=1798190469;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SSxuOL6oWmQxYA3fG7tQHvSrD+jAx6QsRzzeYF0u2/s=;
        b=krc62v+NX+Oy7jDxovQ5y/fAYAhXr3STJBrJUkvuJmJjRo+k00z+i9qqwzuT/DWxKf
         kgyXZ0tawGfRc3BneMYn3UZC1kJ/XMShn3CNdXz2Urn91R7kr7FkyP1JAC9d/M9IdF+I
         4LouefC5oKmTYt7kSgdjwKx21u8cpq09Q+8Af8eFuSzd6ih07ExquvyPJC/2llajh+0t
         mddytOwoLmOLv8cx7s2hXgbiKDe+7L80+2/IGeAGfTeC7KbVM4S0zqVnHZtBOEJMEorT
         RbtItBHq3z5VAF/MlzfPYTSTjr+dufwOtYsO0HDET7tQ/i80vLiqLuh/fFEwMbLCakfz
         ddvw==
X-Forwarded-Encrypted: i=1; AL+hErG3YDFt9+vZ9ewq3e32lqMC+8YuFeMVDfdSeZO0+DMgnJzSS2CXuyaZkEls7y6YckPEAXc9nFb1bnGb@vger.kernel.org
X-Gm-Message-State: AB4q+uFekUfAYlOuBl3vzFk0Qz3glBHtZaGMoS2AW0qb7uqDoM092YPE
	LyG1zcP4PezfxtEkD/zydWTeroLcUmKdsTcVFwwlH+d/Zn3R/PQnsYHAAvrb2FuZq+7CgkrM6RD
	mXr0JWj9Gk9suVbU+qb3uWfvzqLyZ1uPfs/d77kIy50jhYw3VMr/g09lw0iIc2b9y
X-Gm-Gg: AZFdTZeqi2r1M3Ix/B7tSTnJo/grhU49dYPz6kJSOTWXHWrnV2nu2rXxZGLCW8ncEby
	zO1vlu4izMBHjHGHNvHZIl93RXq1cwEij69LJvf5fpfn8LsBoem1ZCpM0OX7t8N5r35/ApO4J/t
	F3ChqhiEPFu9Mhi7nFd1KTvyRbTEARky/w3xyxd8dIheqnV//FRnVm9LwKcZ/9ObQFAnXOfDN0y
	XFxw+qeELRE1jJPAUEbO3+7OO2RGmMnWuamiJSdQ+DSCynSNvlsYuhYcHZze0YXGdEntjdQGrbD
	11iehI439xxPkjza6aj/SEp+x6rI6A8JMBdmgpYN7TaM7Hiu5BVaJ6QLDItLF1/8tUKJBhc57Sw
	zUEdCyRnz1+66Q0Qi/dsryC8N13htRzHcX0c6xm/e2Y9FPp9yn6eZ4XtJPEtYj+5O0euYp/FGaQ
	==
X-Received: by 2002:a17:902:ce10:b0:2f5:23f6:4282 with SMTP id d9443c01a7336-2f56b6adf64mr14080725ad.56.1797585668686;
        Fri, 18 Dec 2026 01:21:08 -0800 (PST)
X-Received: by 2002:a17:902:ce10:b0:2f5:23f6:4282 with SMTP id d9443c01a7336-2f56b6adf64mr14080025ad.56.1797585667812;
        Fri, 18 Dec 2026 01:21:07 -0800 (PST)
Received: from oss.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f52bf8788esm60865475ad.11.2026.12.18.01.20.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:21:06 -0800 (PST)
Date: Fri, 18 Dec 2026 14:50:55 +0530
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, afd@ti.com, andrew@lunn.ch,
        hkallweit1@gmail.com, linux@armlinux.org.uk, richardcochran@gmail.com,
        andersson@kernel.org, konradybcio@kernel.org,
        alexandre.torgue@foss.st.com, peppe.cavallaro@st.com,
        joabreu@synopsys.com, maxime.chevallier@bootlin.com,
        mcoquelin.stm32@gmail.com, lorenzo.bianconi@oss.qualcomm.com,
        netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net-next v5 05/10] net: stmmac: qcom-ethqos: add
 DLL-bypass for PHY-managed RGMII delays
Message-ID: <ayT69+S3yuANx14Q@oss.qualcomm.com>
References: <20261214-shikra_ethernet-v5-5-ea0221089a80@oss.qualcomm.com>
 <179753000205.3147.3982694006368345416@kernel.org>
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
In-Reply-To: <179753000205.3147.3982694006368345416@kernel.org>
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24fb05 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=4AaRwo7DHhY4PtaQh5wA:9 a=CjuIK1q_8ugA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfX1KK00fk8u/e0
 JJBmoEg3bDHsqlkQ+XnESf1X6YgVxO2unkk+0Zr6NCq4wTPKTsxP8DzTE42IJSCNz9nXoDtRII+
 ozcrRiiu5or2Kqagpe2LVj+I6IjHods=
X-Proofpoint-GUID: 1ETWrZvsGarAK_WP0SS3d1Exs6Nogt4n
X-Proofpoint-ORIG-GUID: 1ETWrZvsGarAK_WP0SS3d1Exs6Nogt4n
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNyBTYWx0ZWRfXxWgDIxKnvfJu
 6U/nO2ooviKbj2QRCZml8gSlf2myNOOswjHSaEB/5TRVW10s2Zh43zi+rE+VfvChn5pLgDgt+ab
 FgZDT809mIdobHfliK6xXNxEJ1MCKb/IoJlEyqYHMrubSiv4SyVJoxypFhoB2r9XjjFXHq3NsB6
 Cgq62PsFOE0EjhWLEYT1e8F8qZVZD8ayDqM5ZT1hVknm0lzCb03vkObK6XgSzNl7ILDW/xby1kA
 t7ZAbFyqPwAD3eWnzZG8FIwG8dpkpNaZsRRYDN6GR3KmdPdSnETDxwbp26VmmaHjeB0pt3lxwdv
 42Il5p67PjuJ6ngc0K1ueJLZyQI4k8Ua3TuetGwIwf/CKq/TPcYV/v6NqL/xCLOfuf7iM2ufjIX
 81UTLJN7ZZWnPgFbbGf18Pg3jAWp/CRkvm36ReLqTusWMVcD1RTT9Nsy5V/nxFsxNBAEEky2CQn
 L2v9rDVUJqIMmh2Hn9w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180037

On Thu, Dec 17, 2026 at 05:53:22PM +0000, netdev-bot+sashiko@kernel.org wrote:
> > +static void ethqos_rgmii_id_macro_init(struct qcom_ethqos *ethqos, int speed)
> > +{
> 
> [ ... ]
> 
> > +	rgmii_clrmask(ethqos, RGMII_CONFIG2_TX_CLK_PHASE_SHIFT_EN,
> > +		      RGMII_IO_MACRO_CONFIG2);
> > +
> > +	if (speed == SPEED_1000)
> > +		rgmii_clrmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
> > +	else
> > +		rgmii_setmask(ethqos, RGMII_CONFIG2_RSVD_CONFIG15, RGMII_IO_MACRO_CONFIG2);
> 
> [Severity: Low]
> 
> RGMII_CONFIG2_RSVD_CONFIG15 is GENMASK(31, 17). At 10/100M this line
> therefore sets all 15 bits of a field the driver names as reserved.
> Does bypass mode really need the whole field set to ones?
> 
> Everywhere else the driver clears this field. ethqos_rgmii_macro_init()
> always calls rgmii_clrmask() on RGMII_CONFIG2_RSVD_CONFIG15. The POR
> tables also use CONFIG2=0x00002060, where bits 31:17 are zero.
> 
> If the programming guide only needs some bits in this range, could they
> get their own names? Another option is to write a documented value with
> FIELD_PREP().
> 
> > +
> > +	if (ethqos->data->rgmii_config_loopback_en)
> > +		rgmii_setmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
> > +	else
> > +		rgmii_clrmask(ethqos, RGMII_CONFIG_LOOPBACK_EN, RGMII_IO_MACRO_CONFIG);
> > +
> > +	rgmii_setmask(ethqos, RGMII_CONFIG2_RX_PROG_SWAP, RGMII_IO_MACRO_CONFIG2);
> > +}
> > +
> > +static void ethqos_configure_rgmii_id(struct qcom_ethqos *ethqos, int speed)
> > +{
> > +	ethqos_set_func_clk_en(ethqos);
> > +
> > +	/* For rgmii-id mode, the PHY should add the required delays.
> > +	 * Therefore, power down the DLL and program it in bypass mode.
> > +	 * Program the IO_MACRO as per the settings recommended by the
> > +	 * programming guide for bypass mode. This will ensure that the
> > +	 * MAC core doesn't add any additional delays.
> > +	 */
> > +	rgmii_setmask(ethqos, SDCC_DLL_CONFIG_PDN, SDCC_HC_REG_DLL_CONFIG);
> > +	rgmii_setmask(ethqos, SDCC_USR_CTL_DDR_BYPASS, SDCC_USR_CTL);
> > +
> > +	ethqos_rgmii_id_macro_init(ethqos, speed);
> > +}
> > +
> >  static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
> >  				       phy_interface_t interface, int speed,
> >  				       unsigned int mode)
> > @@ -524,6 +589,12 @@ static void ethqos_fix_mac_speed_rgmii(void *bsp_priv,
> >  	unsigned int i;
> >  	u32 val;
> >  
> > +	if (ethqos->data->phy_managed_delays &&
> > +	    ethqos->phy_mode == PHY_INTERFACE_MODE_RGMII_ID) {
> > +		ethqos_configure_rgmii_id(ethqos, speed);
> > +		return;
> > +	}
> > +
> >  	dev = &ethqos->pdev->dev;
> >  
> >  	/* Reset to POR values and enable clk */
> 
> [Severity: Medium]
> 
> This early return skips the "Reset to POR values" loop.
> ethqos_configure_rgmii_id() only sets three bits:
> 
>   RGMII_CONFIG_FUNC_CLK_EN
>   SDCC_DLL_CONFIG_PDN
>   SDCC_USR_CTL_DDR_BYPASS
> 
> ethqos_rgmii_id_macro_init() then changes a fixed set of IO_MACRO
> bits. Is it safe to assume the other registers are already in a usable
> state here?
> 
> These fields are never written on this path, so they keep whatever the
> bootloader or a previous kernel (for example via kexec) left:
> 
>   SDCC_HC_REG_DDR_CONFIG: PRG_DLY_EN, PRG_RCLK_DLY, EXT_PRG_RCLK_DLY_EN,
>                           EXT_PRG_RCLK_DLY_CODE
>   SDCC_HC_REG_DLL_CONFIG: DLL_EN, CDR_EN, CDR_EXT_EN, CK_OUT_EN
>   SDCC_HC_REG_DLL_CONFIG2 and SDCC_TEST_CTL
>   RGMII_IO_MACRO_CONFIG: INTF_SEL, MAX_SPD_PRG_2, MAX_SPD_PRG_9, GPIO_CFG
>   RGMII_IO_MACRO_CONFIG2: RGMII_CLK_SEL_CFG, CLK_DIVIDE_SEL
> 
> The commit message says:
> 
>   The retained DLL and DDR delay fields are outside the active timing
>   path while the DLL is powered down and DDR bypass is selected.
> 
> The existing has_emac_ge_3 10/100M sequence suggests otherwise. In
> ethqos_fix_mac_speed_rgmii() it sets BIT(30) in SDCC_USR_CTL, which is
> the same DDR_BYPASS bit:
> 
>     rgmii_writel(ethqos, 0x40010800, SDCC_USR_CTL);
> 
> ethqos_rgmii_macro_init() then still programs the external RCLK delay:
> 
>     rgmii_setmask(ethqos, SDCC_DDR_CONFIG_EXT_PRG_RCLK_DLY_EN,
>                   SDCC_HC_REG_DDR_CONFIG);
> 
> If the EXT RCLK delay stays active under DDR bypass, a leftover
> EXT_PRG_RCLK_DLY_EN would add a MAC RX delay on top of the PHY's
> rgmii-id delay. Is that possible here?
> 
> The has_emac_ge_3 POR tables also use DDR_CONFIG=0x80040800. That means
> PRG_DLY_EN (bit 31) is set at reset, and this path never clears it.
> 
> Later in the series, shikra_data (has_emac_ge_3=true) and qcs615_data
> set phy_managed_delays=true and have no rgmii_por table. So no baseline
> is ever written before this sequence runs.
> 
> Should this path explicitly clear the DDR_CONFIG delay enables, the DLL
> enables and the INTF_SEL and MAX_SPD_PRG fields?
> 

The DLL-bypass programming sequence explicitly programs every register
field required for bypass operation. With the DLL powered down and DDR
bypass selected, the retained DLL/DDR delay state is outside the
active timing path. The remaining untouched fields are not inputs to
the documented bypass sequence, so neither a POR table nor additional
clearing is required.

The RSVD_CONFIG15 value is also part of the prescribed speed-dependent
programming sequence, rather than an arbitrary write to reserved bits.

	Ayaan
