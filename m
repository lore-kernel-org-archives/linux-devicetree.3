Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796405183;
	b=ENEgc2Ef/mi/81Q91T0NaDraZf7aEkZpx4U9fmxeGg7LozsZp79ehziC7dLT2MiE+dzq
	 cesj3wOrRYdHKGWpEcZ8Bl4/hp1jeKhKstBnSI9gXd25Z79IsaMxxi+0bufoiufw37bPk
	 Ikrls301cOE/z0aOwRBddcY6y8fooLjhP4RTezZsA1ZcJv2i1Pxq4VG+AYx4g0Va1NX3L
	 cIplT+Pr6ZX/SCD4fWJqiGhvofNitdkmYyeg+8XgddBePHsBuE1laumKkYrA5WJUVIrmZ
	 N2sIaQgyexiOe5bc7zxaGWIeQfuqHA2Ls+9cg5VwRJaEhTjAHFJiA0cchBEFc7WZ5pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=6L8CqxGN9x1eqnlJDuhb0gTCewipzbLC8TSFjc38ROI=;
	b=r1Dev+8Kbfzfs/tb1DCE5zcPNp9fiani2Ot+tN54D5NQp9K5rPcL0uX1hJZawGOqEmV4
	 FTJ7YQQyvvI4shkHAvJyilsj31muOgA8734DE04cZyzNDMRL8vznfU2uHVJh42OMCvQ69
	 UxJQFjzuqSlc9OLGFLMyr9qnw3QAWOJk7YcgNX+fD258+MQfeAvy12H543dqAvA6SEkcj
	 AaXJzYoqno2nIYAqT2xJ/9rfJxKep1xVnQEgoHXiYuqH1wqs1o8sPmaXY2SVFEhGNAP8Q
	 vH79jxrkchBx3vfwZbIYW+j/uKwuOMlrbo7Zm91WQl0CuKqgotgM2xAc2apHrOcBmsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Efbpojn9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3222D606A33E
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 17:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3222D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Efbpojn9
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so1517089a12.2
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 09:26:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796405179; cv=none;
        d=google.com; s=arc-20260327;
        b=YOUTt2bDQk9zewYvABc6QS78iiUEnOswZtjrCQ0usRfR5N/1cHqu84GDA+J533rbcC
         0oiqK5Ot2m26zzEaxGaG4PAOXZjefBnvDMdYJyp4N+d7K986Jkoz5TupG9rwj/8Roy08
         sQuQ2pfT4B90M+Y2O2G37w0n19kOwEy7raRPls8upju+iIB4XJsulnR59nr6F4OaUnnx
         +PIftwQ96TtlYAOzoO7PA+chw+JziKb6GiD+0ULErPNqzhWU26iMQCULe3RwguXO2amx
         5EBIbSkgF1XnQnKrAoQxO1ghVvAhX2AB7DLY1YzKqOoGBqlBpiP++1L1O+K53GgnMdCM
         +g7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6L8CqxGN9x1eqnlJDuhb0gTCewipzbLC8TSFjc38ROI=;
        fh=47q59tSj2rDfSXv8CzqZXOZiNAO3le0sq67avSEadlg=;
        b=Ek6tJFXYp7YhsI7IqZCbbhku8bTVcZSFppvOi3aSrlDGLCEsHN5W3t0cjBAaIZHqfd
         eiSik6PhDrTz/XOYqNKT6Z8Zs4yMyIvoGAekJ2Ad8TIiXA1XCylaoXFgIj77gND5B+/A
         g2JHVImpprr7p2M3lxepK/qU82KLEx64+8FJzorHcqKLLqXuoxsb1+P79Ce6Jy6s2GYk
         E2ZDAr9/CU+CpNIZdSt8UxriXsvWMMzetHa4fAWjawEZzoB35GV4JJ5FUq57CMjHY1O5
         AQofJ2nZt7k7/Mx3ZvxS+KrgLeYqEeoHreqDaW4BwYhB4snbaVarNMVEDs4wYmOl8O5C
         Uxog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796405179; x=1797009979; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6L8CqxGN9x1eqnlJDuhb0gTCewipzbLC8TSFjc38ROI=;
        b=Efbpojn9mVGyaff1F3UImumQKFCZRNDujgf1calCU8x28qxydXX84SebZJEOHK5i0z
         hzDwRc8NP3of7ttFPSRwQVx+RC2Q+26Pe0hKV++Zholre667jxXcOnDrGB82g/XCsiKO
         1OOXpMsBNCZL6wz7tkm/mgNpFKmsaxfmeWiOJp7B762eYp3MdH9GGyxtPPT42z76ax19
         RnGFONhrDV//zcKckK2+5mVV+Ld2xiDcVFiN3oeOFvHPPlKR0eUy8EPrBgYBeYP9LWWv
         DlgZmTnUSQhDdgjAJrHVC4T9SlO29TzUZWcgT+uvjqZ+Mio9+rnZmtqR8aECAPmuBJN1
         fjWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405179; x=1797009979;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6L8CqxGN9x1eqnlJDuhb0gTCewipzbLC8TSFjc38ROI=;
        b=WDyS8Stj3c1sYg8oTHyMP5PCpmawVfaqFycNECzi57/aWA0plH2ncFwNrceilP9LcV
         evJwmgg/Ewio8xOTtgFydmNLhtrwG7/TxJYBOqZUfFB1/RK9qD0N9hCiXpeYnpJdFri/
         PIRLdur/0rmE3tudcFa3BaVfQvubyXy4vxQjFKiBQn+033Zx5R+fqHMeuwuOtryPtGxR
         zvNSROf7MnWaQPG60Ld80WqgMG3wJC9ekcvvO55ENCH2mWDorh3X7bmgcjOXCBOBNK7+
         HmFvp5bsCStzckBuhGi7OPHeRuhRqbxA32QUT/y2y4uBY4aL9C43u7QewBwXiQgd/okw
         GNTQ==
X-Forwarded-Encrypted: i=1; AL+hErFIG1X99KatAdbNrriLjsn3LVvaxwMFBuk6+7Er58t3ixoxwwfNdEy/re+lEIiVi3E7970CFQn+vEYA@vger.kernel.org
X-Gm-Message-State: APuU4Z9vS9L8cRsD2sE2g7cuyTEg/rCYsjwpce9rx5GBIqkNSIsvPPsU
	nzcrpRWsYPXY07ukZQCo9Cy2XEeTjVkpGXj+wnU/bg/qk6SEVZ7kqm9qb1LyxmCX0QOBQQTKVDy
	MT/gZoS1LmSI3+M00ChbJ0qrBeVYIP4Z+eDfe41xBHg==
X-Gm-Gg: AZFdTZfkdVv0GJib4IsB2L2jVuR59uHyZEXuheFGD3GY7QEKkOK4BCxScg9cazGQzH6
	waTb5DfQtOGdnyQbF5RtTfooBcdMZdprKJG8O0yfMxXXe8n+/ulEcNpJ2bZGk/SZG9zUDBPU+ve
	GmK5HSA5oxQlxoNQd2kzE2m6Uxxob38Ba/Q0xSiXf6L+hWsiJ4d421nwJegwr92hr/3E4ZuXjwE
	UlAtUL3Z2fP1kN2RINRqyvJ1fNIa+eZ5oafuo6Y5Bb2Akam4xAbY8ITjo7fXwvX74+aEKwkf0Ur
	/CX4ZKGaEX2oZkVLhiRrxHTYg8bGwWnue3Wg80hvfY27SAYt0prz9wv79bg7+K3h3YQ4JU+ZoqA
	d7vQf8KPDp9HvYQHShLqCU8Iz4qzjLg6Jz2JdkZmvkudPEKVTvQqVIjQItsOb7A1avz4UfL8=
X-Received: by 2002:a05:6402:42c6:b0:6b1:a86c:7b with SMTP id
 4fb4d7f45d1cf-6bcc2253887mr1530189a12.36.1796405179364; Fri, 04 Dec 2026
 09:26:19 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261203145330epcas5p332fdabee390cab483d23aa1a83ef5855@epcas5p3.samsung.com>
 <20261203151046.1562399-1-raghav.s@samsung.com> <20261203151046.1562399-8-raghav.s@samsung.com>
 <CADrjBPoA7oqpUMUfXwcLxhYizQ-+g6+YRB+aNbjKiJ5SGkEkLQ@mail.gmail.com>
In-Reply-To: <CADrjBPoA7oqpUMUfXwcLxhYizQ-+g6+YRB+aNbjKiJ5SGkEkLQ@mail.gmail.com>
From: Peter Griffin <peter.griffin@linaro.org>
Date: Fri, 4 Dec 2026 17:26:07 +0000
X-Gm-Features: Aa3M54qKHCb-b3xXbW8sOUXdKUv8VKQISlWntamqTWuyNTrLYeyFJQLqqL2Dy04
Message-ID: <CADrjBPpeqgzbY-ckaJ1OX1ZswkqDHVrxa8AP637X4RC_iaG53A@mail.gmail.com>
Subject: Re: [PATCH v4 07/14] clk: samsung: exynos8855: add block peric clock
To: Raghav Sharma <raghav.s@samsung.com>
Cc: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
	alim.akhtar@samsung.com, sboyd@kernel.org, bmasney+clk@redhat.com, 
	jbrunet+clk@baylibre.com, robh@kernel.org, conor+dt@kernel.org, 
	linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com, 
	pokala.reddy@samsung.com
Content-Type: text/plain; charset="UTF-8"

Hi Raghav,

On Fri, 4 Dec 2026 at 16:58, Peter Griffin <peter.griffin@linaro.org> wrote:
>
> On Thu, 3 Dec 2026 at 15:11, Raghav Sharma <raghav.s@samsung.com> wrote:
> >
> > From: Alim Akhtar <alim.akhtar@samsung.com>
> >
> > Register compatible and cmu_info data for CMU_PERIC,
> > this provide clocks to PERIC block
> >
> > Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
> > Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
> > ---
>
> Reviewed-by: Peter Griffin <peter.griffin@linaro.org>

Sorry, I just noticed, this patch also has the same issue with
inconsistent name mangling regarding `ipclkport`. So I'll withdraw the
reviewed-by until that is fixed.

Thanks,

Peter.

>
> >  drivers/clk/samsung/clk-exynos8855.c | 719 +++++++++++++++++++++++++++
> >  1 file changed, 719 insertions(+)
> >
> > diff --git a/drivers/clk/samsung/clk-exynos8855.c b/drivers/clk/samsung/clk-exynos8855.c
> > index 3fade1d1155f..e5b3e4f03b31 100644
> > --- a/drivers/clk/samsung/clk-exynos8855.c
> > +++ b/drivers/clk/samsung/clk-exynos8855.c
> > @@ -16,8 +16,10 @@
> >  #include "clk-exynos-arm64.h"
> >
> >  /* NOTE: Must be equal to the last clock ID increased by one */
> > +#define CLKS_NR_PERIC  (CLK_GOUT_PERIC_USI05_I2C_IPCLKPORT_IPCLK + 1)
> >  #define CLKS_NR_TOP    (CLK_GOUT_CLKCMU_G3D_HTU + 1)
> >
> > +#define EXYNOS8855_PERIC_GATE_DBG_OFFSET       0x2024
> >  #define EXYNOS8855_TOP_GATE_DBG_OFFSET         0x20A0
> >
> >  #define EXYNOS8855_DRCG_EN_OFFSET      0x104
> > @@ -1439,6 +1441,720 @@ static void __init exynos8855_cmu_top_init(struct device_node *np)
> >  CLK_OF_DECLARE(exynos8855_cmu_top, "samsung,exynos8855-cmu-top",
> >                exynos8855_cmu_top_init);
> >
> > +/* ---- CMU_PERIC -------------------------------------------- */
> > +
> > +/* Register Offset defination for CMU_PERIC (0x15400000) */
> > +#define PLL_CON0_MUX_CLKCMU_PERIC_IP_USER      0x0600
> > +#define PLL_CON1_MUX_CLKCMU_PERIC_IP_USER      0x0604
> > +#define PLL_CON0_MUX_CLKCMU_PERIC_MMC_CARD_USER        0x0610
> > +#define PLL_CON1_MUX_CLKCMU_PERIC_MMC_CARD_USER        0x0614
> > +#define PLL_CON0_MUX_CLKCMU_PERIC_NOC_USER     0x0620
> > +#define PLL_CON1_MUX_CLKCMU_PERIC_NOC_USER     0x0624
> > +#define CLK_PERIC_CONTROLLER_OPTION0           0x0800
> > +#define CLKOUT_CON_CMU_PERIC_CLKOUT0           0x0810
> > +#define CLK_CON_MUX_CLK_PERIC_I2C              0x1000
> > +#define CLK_CON_MUX_CLK_PERIC_UART_DBG         0x1004
> > +#define CLK_CON_MUX_CLK_PERIC_USI00            0x1008
> > +#define CLK_CON_MUX_CLK_PERIC_USI01            0x100c
> > +#define CLK_CON_MUX_CLK_PERIC_USI02            0x1010
> > +#define CLK_CON_MUX_CLK_PERIC_USI03            0x1014
> > +#define CLK_CON_MUX_CLK_PERIC_USI04            0x1018
> > +#define CLK_CON_MUX_CLK_PERIC_USI09_USI_OIS    0x101c
> > +#define CLK_CON_MUX_CLK_PERIC_USI10_USI_OIS    0x1020
> > +#define CLK_CON_DIV_CLK_PERIC_NOCP             0x1800
> > +#define CLK_CON_DIV_CLK_PERIC_UART_DBG         0x1804
> > +#define CLK_CON_DIV_CLK_PERIC_USI00_USI                0x1808
> > +#define CLK_CON_DIV_CLK_PERIC_USI01_USI                0x180c
> > +#define CLK_CON_DIV_CLK_PERIC_USI02_USI                0x1810
> > +#define CLK_CON_DIV_CLK_PERIC_USI03_USI                0x1814
> > +#define CLK_CON_DIV_CLK_PERIC_USI04_USI                0x1818
> > +#define CLK_CON_DIV_CLK_PERIC_USI09_USI_OIS    0x181c
> > +#define CLK_CON_DIV_CLK_PERIC_USI10_USI_OIS    0x1820
> > +#define CLK_CON_DIV_CLK_PERIC_USI_I2C          0x1824
> > +#define CLK_CON_GAT_BLK_PERIC_UID_MMC_CARD_IPCLKPORT_SDCLKIN   0x2000
> > +#define CLK_CON_GAT_BLK_PERIC_UID_CMU_PERIC_IPCLKPORT_PCLK     0x2004
> > +#define CLK_CON_GAT_BLK_PERIC_UID_D_TZPC_PERIC_IPCLKPORT_PCLK  0x2008
> > +#define CLK_CON_GAT_BLK_PERIC_UID_GPIO_PERIC_IPCLKPORT_PCLK    0x200c
> > +#define CLK_CON_GAT_BLK_PERIC_UID_GPIO_PERICMMC_IPCLKPORT_PCLK 0x2010
> > +#define CLK_CON_GAT_BLK_PERIC_UID_I3C00_OIS_IPCLKPORT_I_PCLK   0x2014
> > +#define CLK_CON_GAT_BLK_PERIC_UID_MMC_CARD_IPCLKPORT_I_ACLK    0x2018
> > +#define CLK_CON_GAT_BLK_PERIC_UID_PDMA_PERIC_IPCLKPORT_ACLK_PDMA0      0x201c
> > +#define CLK_CON_GAT_BLK_PERIC_UID_PPMU_D_PERIC_IPCLKPORT_ACLK  0x2020
> > +#define CLK_CON_GAT_BLK_PERIC_UID_PPMU_D_PERIC_IPCLKPORT_PCLK  0x2024
> > +#define CLK_CON_GAT_BLK_PERIC_UID_QE_D_PDMA_IPCLKPORT_ACLK     0x2028
> > +#define CLK_CON_GAT_BLK_PERIC_UID_QE_D_PDMA_IPCLKPORT_PCLK     0x202c
> > +#define CLK_CON_GAT_BLK_PERIC_UID_QE_D_SPDMA_IPCLKPORT_ACLK    0x2030
> > +#define CLK_CON_GAT_BLK_PERIC_UID_QE_D_SPDMA_IPCLKPORT_PCLK    0x2034
> > +#define CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_CLK_PERIC_NOCP_IPCLKPORT_CLK                0x2038
> > +#define CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_NOCP_IPCLKPORT_CLK     0x203c
> > +#define CLK_CON_GAT_BLK_PERIC_UID_S2MPU_S0_PERIC_IPCLKPORT_CLK                 0x2040
> > +#define CLK_CON_GAT_BLK_PERIC_UID_S2MPU_S0_PMMU0_PERIC_IPCLKPORT_CLK           0x2044
> > +#define CLK_CON_GAT_BLK_PERIC_UID_S2PC_PERIC_IPCLKPORT_PCLK                    0x2048
> > +#define CLK_CON_GAT_BLK_PERIC_UID_SLH_AXI_MI_LP_CSIS_PERIC_IPCLKPORT_I_CLK     0x204c
> > +#define CLK_CON_GAT_BLK_PERIC_UID_SLH_AXI_MI_P_PERIC_IPCLKPORT_I_CLK           0x2050
> > +#define CLK_CON_GAT_BLK_PERIC_UID_SLH_AXI_SI_D_PERIC_IPCLKPORT_I_CLK           0x2054
> > +#define CLK_CON_GAT_BLK_PERIC_UID_SPC_PERIC_IPCLKPORT_PCLK                     0x2058
> > +#define CLK_CON_GAT_BLK_PERIC_UID_SPDMA_PERIC_IPCLKPORT_ACLK_PDMA1             0x205c
> > +#define CLK_CON_GAT_BLK_PERIC_UID_SYSREG_PERIC_IPCLKPORT_PCLK  0x2060
> > +#define CLK_CON_GAT_BLK_PERIC_UID_UART_DBG_IPCLKPORT_PCLK      0x2064
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI00_I2C_IPCLKPORT_PCLK     0x2068
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI00_USI_IPCLKPORT_PCLK     0x206c
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI01_I2C_IPCLKPORT_PCLK     0x2070
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI01_USI_IPCLKPORT_PCLK     0x2074
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI02_I2C_IPCLKPORT_PCLK     0x2078
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI02_USI_IPCLKPORT_PCLK     0x207c
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI03_I2C_IPCLKPORT_PCLK     0x2080
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI03_USI_IPCLKPORT_PCLK     0x2084
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI04_I2C_IPCLKPORT_PCLK     0x2088
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI04_USI_IPCLKPORT_PCLK     0x208c
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI05_I2C_IPCLKPORT_PCLK     0x2090
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI09_USI_OIS_IPCLKPORT_PCLK 0x2094
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI10_USI_OIS_IPCLKPORT_PCLK 0x2098
> > +#define CLK_CON_GAT_BLK_PERIC_UID_VGEN_D_PDMA_IPCLKPORT_CLK    0x209c
> > +#define CLK_CON_GAT_BLK_PERIC_UID_VGEN_D_SPDMA_IPCLKPORT_CLK   0x20a0
> > +#define CLK_CON_GAT_BLK_PERIC_UID_VGEN_LITE_D_PERIC_IPCLKPORT_CLK      0x20a4
> > +#define CLK_CON_GAT_BLK_PERIC_UID_XIU_D0_PERIC_IPCLKPORT_ACLK  0x20a8
> > +#define CLK_CON_GAT_BLK_PERIC_UID_XIU_D1_PERIC_IPCLKPORT_ACLK  0x20ac
> > +#define CLK_CON_GAT_BLK_PERIC_UID_XIU_MMU_PERIC_IPCLKPORT_ACLK 0x20b0
> > +#define CLK_CON_GAT_BLK_PERIC_UID_XIU_P_PERIC_IPCLKPORT_ACLK   0x20b4
> > +#define CLK_CON_GAT_BLK_PERIC_UID_BLK_PERIC_FRC_OTP_DESERIAL_IPCLKPORT_I_CLK   0x20b8
> > +#define CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_CLK_PERIC_OSCCLK_IPCLKPORT_CLK      0x20bc
> > +#define CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_UART_DBG_IPCLKPORT_CLK 0x20c0
> > +#define CLK_CON_GAT_BLK_PERIC_UID_UART_DBG_IPCLKPORT_IPCLK     0x20c4
> > +#define CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI00_USI_IPCLKPORT_CLK        0x20c8
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI00_USI_IPCLKPORT_IPCLK    0x20cc
> > +#define CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI01_USI_IPCLKPORT_CLK        0x20d0
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI01_USI_IPCLKPORT_IPCLK    0x20d4
> > +#define CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI02_USI_IPCLKPORT_CLK        0x20d8
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI02_USI_IPCLKPORT_IPCLK    0x20dc
> > +#define CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI03_USI_IPCLKPORT_CLK        0x20e0
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI03_USI_IPCLKPORT_IPCLK    0x20e4
> > +#define CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI04_USI_IPCLKPORT_CLK        0x20e8
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI04_USI_IPCLKPORT_IPCLK    0x20ec
> > +#define CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI09_USI_OIS_IPCLKPORT_CLK    0x20f0
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI09_USI_OIS_IPCLKPORT_IPCLK        0x20f4
> > +#define CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI10_USI_OIS_IPCLKPORT_CLK    0x20f8
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI10_USI_OIS_IPCLKPORT_IPCLK        0x20fc
> > +#define CLK_CON_GAT_BLK_PERIC_UID_I3C00_OIS_IPCLKPORT_I_SCLK   0x2100
> > +#define CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_CLK_PERIC_USI_I2C_IPCLKPORT_CLK     0x2104
> > +#define CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI_I2C_IPCLKPORT_CLK  0x2108
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI00_I2C_IPCLKPORT_IPCLK    0x210c
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI01_I2C_IPCLKPORT_IPCLK    0x2110
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI02_I2C_IPCLKPORT_IPCLK    0x2114
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI03_I2C_IPCLKPORT_IPCLK    0x2118
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI04_I2C_IPCLKPORT_IPCLK    0x211c
> > +#define CLK_CON_GAT_BLK_PERIC_UID_USI05_I2C_IPCLKPORT_IPCLK    0x2120
> > +#define QCH_CON_MMC_CARD_QCH   0x3000
> > +#define QCH_CON_CMU_PERIC_QCH  0x3004
> > +#define QCH_CON_D_TZPC_PERIC_QCH       0x3008
> > +#define QCH_CON_GPIO_PERIC_QCH_GPIO    0x300c
> > +#define QCH_CON_GPIO_PERICMMC_QCH_GPIO 0x3010
> > +#define QCH_CON_PDMA_PERIC_QCH 0x3014
> > +#define QCH_CON_PPMU_D_PERIC_QCH       0x3018
> > +#define QCH_CON_S2MPU_S0_PERIC_QCH_S0  0x3024
> > +#define QCH_CON_S2MPU_S0_PMMU0_PERIC_QCH_S0    0x3028
> > +#define QCH_CON_S2PC_PERIC_QCH 0x302c
> > +#define QCH_CON_SPC_PERIC_QCH  0x3048
> > +#define QCH_CON_SPDMA_PERIC_QCH        0x304c
> > +#define QCH_CON_SYSREG_PERIC_QCH       0x3050
> > +#define QCH_CON_UART_DBG_QCH   0x3054
> > +#define QCH_CON_USI00_I2C_QCH  0x3058
> > +#define QCH_CON_USI00_USI_QCH  0x305c
> > +#define QCH_CON_USI01_I2C_QCH  0x3060
> > +#define QCH_CON_USI01_USI_QCH  0x3064
> > +#define QCH_CON_USI02_I2C_QCH  0x3068
> > +#define QCH_CON_USI02_USI_QCH  0x306c
> > +#define QCH_CON_USI03_I2C_QCH  0x3070
> > +#define QCH_CON_USI03_USI_QCH  0x3074
> > +#define QCH_CON_USI04_I2C_QCH  0x3078
> > +#define QCH_CON_USI04_USI_QCH  0x307c
> > +#define QCH_CON_USI05_I2C_QCH  0x3080
> > +#define QCH_CON_USI09_USI_OIS_QCH      0x3084
> > +#define QCH_CON_USI10_USI_OIS_QCH      0x3088
> > +
> > +static const unsigned long peric_clk_regs[] __initconst = {
> > +       PLL_CON0_MUX_CLKCMU_PERIC_IP_USER,
> > +       PLL_CON1_MUX_CLKCMU_PERIC_IP_USER,
> > +       PLL_CON0_MUX_CLKCMU_PERIC_MMC_CARD_USER,
> > +       PLL_CON1_MUX_CLKCMU_PERIC_MMC_CARD_USER,
> > +       PLL_CON0_MUX_CLKCMU_PERIC_NOC_USER,
> > +       PLL_CON1_MUX_CLKCMU_PERIC_NOC_USER,
> > +       CLK_PERIC_CONTROLLER_OPTION0,
> > +       CLKOUT_CON_CMU_PERIC_CLKOUT0,
> > +       CLK_CON_MUX_CLK_PERIC_I2C,
> > +       CLK_CON_MUX_CLK_PERIC_UART_DBG,
> > +       CLK_CON_MUX_CLK_PERIC_USI00,
> > +       CLK_CON_MUX_CLK_PERIC_USI01,
> > +       CLK_CON_MUX_CLK_PERIC_USI02,
> > +       CLK_CON_MUX_CLK_PERIC_USI03,
> > +       CLK_CON_MUX_CLK_PERIC_USI04,
> > +       CLK_CON_MUX_CLK_PERIC_USI09_USI_OIS,
> > +       CLK_CON_MUX_CLK_PERIC_USI10_USI_OIS,
> > +       CLK_CON_DIV_CLK_PERIC_NOCP,
> > +       CLK_CON_DIV_CLK_PERIC_UART_DBG,
> > +       CLK_CON_DIV_CLK_PERIC_USI00_USI,
> > +       CLK_CON_DIV_CLK_PERIC_USI01_USI,
> > +       CLK_CON_DIV_CLK_PERIC_USI02_USI,
> > +       CLK_CON_DIV_CLK_PERIC_USI03_USI,
> > +       CLK_CON_DIV_CLK_PERIC_USI04_USI,
> > +       CLK_CON_DIV_CLK_PERIC_USI09_USI_OIS,
> > +       CLK_CON_DIV_CLK_PERIC_USI10_USI_OIS,
> > +       CLK_CON_DIV_CLK_PERIC_USI_I2C,
> > +       CLK_CON_GAT_BLK_PERIC_UID_MMC_CARD_IPCLKPORT_SDCLKIN,
> > +       CLK_CON_GAT_BLK_PERIC_UID_CMU_PERIC_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_D_TZPC_PERIC_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_GPIO_PERIC_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_GPIO_PERICMMC_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_I3C00_OIS_IPCLKPORT_I_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_MMC_CARD_IPCLKPORT_I_ACLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_PDMA_PERIC_IPCLKPORT_ACLK_PDMA0,
> > +       CLK_CON_GAT_BLK_PERIC_UID_PPMU_D_PERIC_IPCLKPORT_ACLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_PPMU_D_PERIC_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_QE_D_PDMA_IPCLKPORT_ACLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_QE_D_PDMA_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_QE_D_SPDMA_IPCLKPORT_ACLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_QE_D_SPDMA_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_CLK_PERIC_NOCP_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_NOCP_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_S2MPU_S0_PERIC_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_S2MPU_S0_PMMU0_PERIC_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_S2PC_PERIC_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_SLH_AXI_MI_LP_CSIS_PERIC_IPCLKPORT_I_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_SLH_AXI_MI_P_PERIC_IPCLKPORT_I_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_SLH_AXI_SI_D_PERIC_IPCLKPORT_I_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_SPC_PERIC_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_SPDMA_PERIC_IPCLKPORT_ACLK_PDMA1,
> > +       CLK_CON_GAT_BLK_PERIC_UID_SYSREG_PERIC_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_UART_DBG_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI00_I2C_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI00_USI_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI01_I2C_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI01_USI_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI02_I2C_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI02_USI_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI03_I2C_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI03_USI_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI04_I2C_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI04_USI_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI05_I2C_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI09_USI_OIS_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI10_USI_OIS_IPCLKPORT_PCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_VGEN_D_PDMA_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_VGEN_D_SPDMA_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_VGEN_LITE_D_PERIC_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_XIU_D0_PERIC_IPCLKPORT_ACLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_XIU_D1_PERIC_IPCLKPORT_ACLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_XIU_MMU_PERIC_IPCLKPORT_ACLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_XIU_P_PERIC_IPCLKPORT_ACLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_BLK_PERIC_FRC_OTP_DESERIAL_IPCLKPORT_I_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_CLK_PERIC_OSCCLK_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_UART_DBG_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_UART_DBG_IPCLKPORT_IPCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI00_USI_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI00_USI_IPCLKPORT_IPCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI01_USI_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI01_USI_IPCLKPORT_IPCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI02_USI_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI02_USI_IPCLKPORT_IPCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI03_USI_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI03_USI_IPCLKPORT_IPCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI04_USI_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI04_USI_IPCLKPORT_IPCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI09_USI_OIS_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI09_USI_OIS_IPCLKPORT_IPCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI10_USI_OIS_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI10_USI_OIS_IPCLKPORT_IPCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_I3C00_OIS_IPCLKPORT_I_SCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_CLK_PERIC_USI_I2C_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI_I2C_IPCLKPORT_CLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI00_I2C_IPCLKPORT_IPCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI01_I2C_IPCLKPORT_IPCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI02_I2C_IPCLKPORT_IPCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI03_I2C_IPCLKPORT_IPCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI04_I2C_IPCLKPORT_IPCLK,
> > +       CLK_CON_GAT_BLK_PERIC_UID_USI05_I2C_IPCLKPORT_IPCLK,
> > +       QCH_CON_MMC_CARD_QCH,
> > +       QCH_CON_CMU_PERIC_QCH,
> > +       QCH_CON_D_TZPC_PERIC_QCH,
> > +       QCH_CON_GPIO_PERIC_QCH_GPIO,
> > +       QCH_CON_GPIO_PERICMMC_QCH_GPIO,
> > +       QCH_CON_PDMA_PERIC_QCH,
> > +       QCH_CON_PPMU_D_PERIC_QCH,
> > +       QCH_CON_S2MPU_S0_PERIC_QCH_S0,
> > +       QCH_CON_S2MPU_S0_PMMU0_PERIC_QCH_S0,
> > +       QCH_CON_S2PC_PERIC_QCH,
> > +       QCH_CON_SPC_PERIC_QCH,
> > +       QCH_CON_SPDMA_PERIC_QCH,
> > +       QCH_CON_SYSREG_PERIC_QCH,
> > +       QCH_CON_UART_DBG_QCH,
> > +       QCH_CON_USI00_I2C_QCH,
> > +       QCH_CON_USI00_USI_QCH,
> > +       QCH_CON_USI01_I2C_QCH,
> > +       QCH_CON_USI01_USI_QCH,
> > +       QCH_CON_USI02_I2C_QCH,
> > +       QCH_CON_USI02_USI_QCH,
> > +       QCH_CON_USI03_I2C_QCH,
> > +       QCH_CON_USI03_USI_QCH,
> > +       QCH_CON_USI04_I2C_QCH,
> > +       QCH_CON_USI04_USI_QCH,
> > +       QCH_CON_USI05_I2C_QCH,
> > +       QCH_CON_USI09_USI_OIS_QCH,
> > +       QCH_CON_USI10_USI_OIS_QCH,
> > +};
> > +
> > +/* ---- MUX PARENT NAME ARRAYS ---- */
> > +PNAME(mout_clkcmu_peric_ip_user_p) = { "oscclk", "dout_clkcmu_peric_ip" };
> > +PNAME(mout_clkcmu_peric_mmc_card_user_p) = { "oscclk", "dout_clkcmu_peric_mmc_card" };
> > +PNAME(mout_clkcmu_peric_noc_user_p) = { "oscclk", "dout_clkcmu_peric_noc" };
> > +PNAME(mout_clkcmu_peric_i2c_p) = { "oscclk", "mout_clkcmu_peric_ip_user" };
> > +PNAME(mout_clkcmu_peric_uart_dbg_p) = { "oscclk", "mout_clkcmu_peric_ip_user" };
> > +PNAME(mout_clkcmu_peric_usi0n_p) = { "oscclk", "mout_clkcmu_peric_ip_user" };
> > +PNAME(mout_clkcmu_peric_usi09_usi_ois_p) = { "oscclk", "mout_clkcmu_peric_ip_user" };
> > +PNAME(mout_clkcmu_peric_usi10_usi_ois_p) = { "oscclk", "mout_clkcmu_peric_ip_user" };
> > +
> > +/* ---- MUX ---- */
> > +static const struct samsung_mux_clock peric_mux_clks[] __initconst = {
> > +       MUX(CLK_MOUT_PERIC_IP_USER, "mout_clkcmu_peric_ip_user",
> > +           mout_clkcmu_peric_ip_user_p, PLL_CON0_MUX_CLKCMU_PERIC_IP_USER, 4, 1),
> > +       MUX(CLK_MOUT_PERIC_MMC_CARD_USER, "mout_clkcmu_peric_mmc_card_user",
> > +           mout_clkcmu_peric_mmc_card_user_p, PLL_CON0_MUX_CLKCMU_PERIC_MMC_CARD_USER,
> > +               4, 1),
> > +       MUX(CLK_MOUT_PERIC_NOC_USER, "mout_clkcmu_peric_noc_user",
> > +           mout_clkcmu_peric_noc_user_p, PLL_CON0_MUX_CLKCMU_PERIC_NOC_USER, 4, 1),
> > +       MUX(CLK_MOUT_PERIC_I2C, "mout_clkcmu_peric_i2c",
> > +           mout_clkcmu_peric_i2c_p, CLK_CON_MUX_CLK_PERIC_I2C, 0, 1),
> > +       MUX(CLK_MOUT_PERIC_UART_DBG, "mout_clkcmu_peric_uart_dbg",
> > +           mout_clkcmu_peric_uart_dbg_p, CLK_CON_MUX_CLK_PERIC_UART_DBG, 0, 1),
> > +       MUX(CLK_MOUT_PERIC_USI00, "mout_clkcmu_peric_usi00",
> > +           mout_clkcmu_peric_usi0n_p, CLK_CON_MUX_CLK_PERIC_USI00, 0, 1),
> > +       MUX(CLK_MOUT_PERIC_USI01, "mout_clkcmu_peric_usi01",
> > +           mout_clkcmu_peric_usi0n_p, CLK_CON_MUX_CLK_PERIC_USI01, 0, 1),
> > +       MUX(CLK_MOUT_PERIC_USI02, "mout_clkcmu_peric_usi02",
> > +           mout_clkcmu_peric_usi0n_p, CLK_CON_MUX_CLK_PERIC_USI02, 0, 1),
> > +       MUX(CLK_MOUT_PERIC_USI03, "mout_clkcmu_peric_usi03",
> > +           mout_clkcmu_peric_usi0n_p, CLK_CON_MUX_CLK_PERIC_USI03, 0, 1),
> > +       MUX(CLK_MOUT_PERIC_USI04, "mout_clkcmu_peric_usi04",
> > +           mout_clkcmu_peric_usi0n_p, CLK_CON_MUX_CLK_PERIC_USI04, 0, 1),
> > +       MUX(CLK_MOUT_PERIC_USI09_USI_OIS, "mout_clkcmu_peric_usi09_usi_ois",
> > +           mout_clkcmu_peric_usi09_usi_ois_p, CLK_CON_MUX_CLK_PERIC_USI09_USI_OIS, 0, 1),
> > +       MUX(CLK_MOUT_PERIC_USI10_USI_OIS, "mout_clkcmu_peric_usi10_usi_ois",
> > +           mout_clkcmu_peric_usi10_usi_ois_p, CLK_CON_MUX_CLK_PERIC_USI10_USI_OIS, 0, 1),
> > +};
> > +
> > +/* ---- DIV ---- */
> > +static const struct samsung_div_clock peric_div_clks[] __initconst = {
> > +       DIV(CLK_DOUT_PERIC_NOCP, "dout_clkcmu_peric_nocp",
> > +           "mout_clkcmu_peric_noc_user", CLK_CON_DIV_CLK_PERIC_NOCP,
> > +           0, 4),
> > +       DIV(CLK_DOUT_PERIC_UART_DBG, "dout_clkcmu_peric_uart_dbg",
> > +           "mout_clkcmu_peric_uart_dbg", CLK_CON_DIV_CLK_PERIC_UART_DBG,
> > +           0, 4),
> > +       DIV(CLK_DOUT_PERIC_USI00_USI, "dout_clkcmu_peric_usi00_usi",
> > +           "mout_clkcmu_peric_usi00", CLK_CON_DIV_CLK_PERIC_USI00_USI,
> > +           0, 4),
> > +       DIV(CLK_DOUT_PERIC_USI01_USI, "dout_clkcmu_peric_usi01_usi",
> > +           "mout_clkcmu_peric_usi01", CLK_CON_DIV_CLK_PERIC_USI01_USI,
> > +           0, 4),
> > +       DIV(CLK_DOUT_PERIC_USI02_USI, "dout_clkcmu_peric_usi02_usi",
> > +           "mout_clkcmu_peric_usi02", CLK_CON_DIV_CLK_PERIC_USI02_USI,
> > +           0, 4),
> > +       DIV(CLK_DOUT_PERIC_USI03_USI, "dout_clkcmu_peric_usi03_usi",
> > +           "mout_clkcmu_peric_usi03", CLK_CON_DIV_CLK_PERIC_USI03_USI,
> > +           0, 4),
> > +       DIV(CLK_DOUT_PERIC_USI04_USI, "dout_clkcmu_peric_usi04_usi",
> > +           "mout_clkcmu_peric_usi04", CLK_CON_DIV_CLK_PERIC_USI04_USI,
> > +           0, 4),
> > +       DIV(CLK_DOUT_PERIC_USI09_USI_OIS, "dout_clkcmu_peric_usi09_usi_ois",
> > +           "mout_clkcmu_peric_usi09_usi_ois", CLK_CON_DIV_CLK_PERIC_USI09_USI_OIS,
> > +           0, 4),
> > +       DIV(CLK_DOUT_PERIC_USI10_USI_OIS, "dout_clkcmu_peric_usi10_usi_ois",
> > +           "mout_clkcmu_peric_usi10_usi_ois", CLK_CON_DIV_CLK_PERIC_USI10_USI_OIS,
> > +           0, 4),
> > +       DIV(CLK_DOUT_PERIC_USI_I2C, "dout_clkcmu_peric_usi_i2c",
> > +           "mout_clkcmu_peric_i2c", CLK_CON_DIV_CLK_PERIC_USI_I2C,
> > +           0, 4),
> > +};
> > +
> > +/* ---- GATE ---- */
> > +static const struct samsung_gate_clock peric_gate_clks[] __initconst = {
> > +       GATE(CLK_GOUT_PERIC_CMU_PERIC_PCLK, "gout_peric_cmu_peric_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_CMU_PERIC_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_SYSREG_PERIC_PCLK, "gout_preic_sysreg_peric_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_SYSREG_PERIC_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_UART_DBG_PERIC_PCLK, "gout_peric_uart_dbg_peric_pclk",
> > +            "dout_clkcmu_peric_uart_dbg",
> > +            CLK_CON_GAT_BLK_PERIC_UID_UART_DBG_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI_PERIC_PCLK, "gout_peric_usi_peric_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI00_USI_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_MMC_CARD_IPCLKPORT_SDCLKIN,
> > +            "gout_peric_mmc_card_ipclkport_sdclkin",
> > +            "mout_clkcmu_peric_mmc_card_user",
> > +            CLK_CON_GAT_BLK_PERIC_UID_MMC_CARD_IPCLKPORT_SDCLKIN,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_D_TZPC_PERIC_IPCLKPORT_PCLK,
> > +            "gout_peric_d_tzpc_peric_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_D_TZPC_PERIC_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_GPIO_PERIC_IPCLKPORT_PCLK,
> > +            "gout_peric_gpio_peric_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_GPIO_PERIC_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_GPIO_PERICMMC_IPCLKPORT_PCLK,
> > +            "gout_peric_gpio_pericmmc_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_GPIO_PERICMMC_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_I3C00_OIS_IPCLKPORT_I_PCLK,
> > +            "gout_peric_i3c00_ois_ipclkport_i_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_I3C00_OIS_IPCLKPORT_I_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_MMC_CARD_IPCLKPORT_I_ACLK,
> > +            "gout_peric_mmc_card_ipclkport_i_aclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_MMC_CARD_IPCLKPORT_I_ACLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_PDMA_PERIC_IPCLKPORT_ACLK_PDMA0,
> > +            "gout_peric_pdma_peric_ipclkport_aclk_pdma0",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_PDMA_PERIC_IPCLKPORT_ACLK_PDMA0,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_PPMU_D_PERIC_IPCLKPORT_ACLK,
> > +            "gout_peric_ppmu_d_peric_ipclkport_aclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_PPMU_D_PERIC_IPCLKPORT_ACLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_PPMU_D_PERIC_IPCLKPORT_PCLK,
> > +            "gout_peric_ppmu_d_peric_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_PPMU_D_PERIC_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_QE_D_PDMA_IPCLKPORT_ACLK,
> > +            "gout_peric_qe_d_pdma_ipclkport_aclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_QE_D_PDMA_IPCLKPORT_ACLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_QE_D_PDMA_IPCLKPORT_PCLK,
> > +            "gout_peric_qe_d_pdma_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_QE_D_PDMA_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_QE_D_SPDMA_IPCLKPORT_ACLK,
> > +            "gout_peric_qe_d_spdma_ipclkport_aclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_QE_D_SPDMA_IPCLKPORT_ACLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_QE_D_SPDMA_IPCLKPORT_PCLK,
> > +            "gout_peric_qe_d_spdma_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_QE_D_SPDMA_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_RSTNSYNC_CLK_PERIC_NOCP_IPCLKPORT_CLK,
> > +            "gout_peric_rstnsync_clk_peric_nocp_ipclkport_clk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_CLK_PERIC_NOCP_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_RSTNSYNC_SR_CLK_PERIC_NOCP_IPCLKPORT_CLK,
> > +            "gout_peric_rstnsync_sr_clk_peric_nocp_ipclkport_clk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_NOCP_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_S2MPU_S0_PERIC_IPCLKPORT_CLK,
> > +            "gout_peric_s2mpu_s0_peric_ipclkport_clk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_S2MPU_S0_PERIC_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_S2MPU_S0_PMMU0_PERIC_IPCLKPORT_CLK,
> > +            "gout_peric_s2mpu_s0_pmmu0_peric_ipclkport_clk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_S2MPU_S0_PMMU0_PERIC_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_S2PC_PERIC_IPCLKPORT_PCLK,
> > +            "gout_peric_s2pc_peric_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_S2PC_PERIC_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_SLH_AXI_MI_LP_CSIS_PERIC_IPCLKPORT_I_CLK,
> > +            "gout_peric_slh_axi_mi_lp_csis_peric_ipclkport_i_clk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_SLH_AXI_MI_LP_CSIS_PERIC_IPCLKPORT_I_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_SLH_AXI_MI_P_PERIC_IPCLKPORT_I_CLK,
> > +            "gout_peric_slh_axi_mi_p_peric_ipclkport_i_clk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_SLH_AXI_MI_P_PERIC_IPCLKPORT_I_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_SLH_AXI_SI_D_PERIC_IPCLKPORT_I_CLK,
> > +            "gout_peric_slh_axi_si_d_peric_ipclkport_i_clk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_SLH_AXI_SI_D_PERIC_IPCLKPORT_I_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_SPC_PERIC_IPCLKPORT_PCLK,
> > +            "gout_peric_spc_peric_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_SPC_PERIC_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_SPDMA_PERIC_IPCLKPORT_ACLK_PDMA1,
> > +            "gout_peric_spdma_peric_ipclkport_aclk_pdma1",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_SPDMA_PERIC_IPCLKPORT_ACLK_PDMA1,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI00_I2C_IPCLKPORT_PCLK,
> > +            "gout_peric_usi00_i2c_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI00_I2C_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI01_I2C_IPCLKPORT_PCLK,
> > +            "gout_peric_usi01_i2c_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI01_I2C_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI01_USI_IPCLKPORT_PCLK,
> > +            "gout_peric_usi01_usi_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI01_USI_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI02_I2C_IPCLKPORT_PCLK,
> > +            "gout_peric_usi02_i2c_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI02_I2C_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI02_USI_IPCLKPORT_PCLK,
> > +            "gout_peric_usi02_usi_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI02_USI_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI03_I2C_IPCLKPORT_PCLK,
> > +            "gout_peric_usi03_i2c_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI03_I2C_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI03_USI_IPCLKPORT_PCLK,
> > +            "gout_peric_usi03_usi_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI03_USI_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI04_I2C_IPCLKPORT_PCLK,
> > +            "gout_peric_usi04_i2c_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI04_I2C_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI04_USI_IPCLKPORT_PCLK,
> > +            "gout_peric_usi04_usi_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI04_USI_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI05_I2C_IPCLKPORT_PCLK,
> > +            "gout_peric_usi05_i2c_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI05_I2C_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI09_USI_OIS_IPCLKPORT_PCLK,
> > +            "gout_peric_usi09_usi_ois_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI09_USI_OIS_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI10_USI_OIS_IPCLKPORT_PCLK,
> > +            "gout_peric_usi10_usi_ois_ipclkport_pclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI10_USI_OIS_IPCLKPORT_PCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_VGEN_D_PDMA_IPCLKPORT_CLK,
> > +            "gout_peric_vgen_d_pdma_ipclkport_clk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_VGEN_D_PDMA_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_VGEN_D_SPDMA_IPCLKPORT_CLK,
> > +            "gout_peric_vgen_d_spdma_ipclkport_clk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_VGEN_D_SPDMA_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_VGEN_LITE_D_PERIC_IPCLKPORT_CLK,
> > +            "gout_peric_vgen_lite_d_peric_ipclkport_clk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_VGEN_LITE_D_PERIC_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_XIU_D0_PERIC_IPCLKPORT_ACLK,
> > +            "gout_peric_xiu_d0_peric_ipclkport_aclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_XIU_D0_PERIC_IPCLKPORT_ACLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_XIU_D1_PERIC_IPCLKPORT_ACLK,
> > +            "gout_peric_xiu_d1_peric_ipclkport_aclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_XIU_D1_PERIC_IPCLKPORT_ACLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_XIU_MMU_PERIC_IPCLKPORT_ACLK,
> > +            "gout_peric_xiu_mmu_peric_ipclkport_aclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_XIU_MMU_PERIC_IPCLKPORT_ACLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_XIU_P_PERIC_IPCLKPORT_ACLK,
> > +            "gout_peric_xiu_p_peric_ipclkport_aclk",
> > +            "dout_clkcmu_peric_nocp",
> > +            CLK_CON_GAT_BLK_PERIC_UID_XIU_P_PERIC_IPCLKPORT_ACLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_RSTNSYNC_SR_CLK_PERIC_UART_DBG_IPCLKPORT_CLK,
> > +            "gout_peric_rstnsync_sr_clk_peric_uart_dbg_ipclkport_clk",
> > +            "dout_clkcmu_peric_uart_dbg",
> > +            CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_UART_DBG_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_UART_DBG_IPCLKPORT_IPCLK,
> > +            "gout_peric_uart_dbg_ipclkport_ipclk",
> > +            "dout_clkcmu_peric_uart_dbg",
> > +            CLK_CON_GAT_BLK_PERIC_UID_UART_DBG_IPCLKPORT_IPCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_RSTNSYNC_SR_CLK_PERIC_USI00_USI_IPCLKPORT_CLK,
> > +            "gout_peric_rstnsync_sr_clk_peric_usi00_usi_ipclkport_clk",
> > +            "dout_clkcmu_peric_usi00_usi",
> > +            CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI00_USI_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI00_USI_IPCLKPORT_IPCLK,
> > +            "gout_peric_usi00_usi_ipclkport_ipclk",
> > +            "dout_clkcmu_peric_usi00_usi",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI00_USI_IPCLKPORT_IPCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_RSTNSYNC_SR_CLK_PERIC_USI01_USI_IPCLKPORT_CLK,
> > +            "gout_peric_rstnsync_sr_clk_peric_usi01_usi_ipclkport_clk",
> > +            "dout_clkcmu_peric_usi01_usi",
> > +            CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI01_USI_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI01_USI_IPCLKPORT_IPCLK,
> > +            "gout_peric_usi01_usi_ipclkport_ipclk",
> > +            "dout_clkcmu_peric_usi01_usi",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI01_USI_IPCLKPORT_IPCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_RSTNSYNC_SR_CLK_PERIC_USI02_USI_IPCLKPORT_CLK,
> > +            "gout_peric_rstnsync_sr_clk_peric_usi02_usi_ipclkport_clk",
> > +            "dout_clkcmu_peric_usi02_usi",
> > +            CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI02_USI_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI02_USI_IPCLKPORT_IPCLK,
> > +            "gout_peric_usi02_usi_ipclkport_ipclk",
> > +            "dout_clkcmu_peric_usi02_usi",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI02_USI_IPCLKPORT_IPCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_RSTNSYNC_SR_CLK_PERIC_USI03_USI_IPCLKPORT_CLK,
> > +            "gout_peric_rstnsync_sr_clk_peric_usi03_usi_ipclkport_clk",
> > +            "dout_clkcmu_peric_usi03_usi",
> > +            CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI03_USI_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI03_USI_IPCLKPORT_IPCLK,
> > +            "gout_peric_usi03_usi_ipclkport_ipclk",
> > +            "dout_clkcmu_peric_usi03_usi",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI03_USI_IPCLKPORT_IPCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_RSTNSYNC_SR_CLK_PERIC_USI04_USI_IPCLKPORT_CLK,
> > +            "gout_peric_rstnsync_sr_clk_peric_usi04_usi_ipclkport_clk",
> > +            "dout_clkcmu_peric_usi04_usi",
> > +            CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI04_USI_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI04_USI_IPCLKPORT_IPCLK,
> > +            "gout_peric_usi04_usi_ipclkport_ipclk",
> > +            "dout_clkcmu_peric_usi04_usi",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI04_USI_IPCLKPORT_IPCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_RSTNSYNC_SR_CLK_PERIC_USI09_USI_OIS_IPCLKPORT_CLK,
> > +            "gout_peric_rstnsync_sr_clk_peric_usi09_usi_ois_ipclkport_clk",
> > +            "dout_clkcmu_peric_usi09_usi_ois",
> > +            CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI09_USI_OIS_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI09_USI_OIS_IPCLKPORT_IPCLK,
> > +            "gout_peric_usi09_usi_ois_ipclkport_ipclk",
> > +            "dout_clkcmu_peric_usi09_usi_ois",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI09_USI_OIS_IPCLKPORT_IPCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_RSTNSYNC_SR_CLK_PERIC_USI10_USI_OIS_IPCLKPORT_CLK,
> > +            "gout_peric_rstnsync_sr_clk_peric_usi10_usi_ois_ipclkport_clk",
> > +            "dout_clkcmu_peric_usi10_usi_ois",
> > +            CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI10_USI_OIS_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI10_USI_OIS_IPCLKPORT_IPCLK,
> > +            "gout_peric_usi10_usi_ois_ipclkport_ipclk",
> > +            "dout_clkcmu_peric_usi10_usi_ois",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI10_USI_OIS_IPCLKPORT_IPCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_I3C00_OIS_IPCLKPORT_I_SCLK,
> > +            "gout_peric_i3c00_ois_ipclkport_i_sclk",
> > +            "dout_clkcmu_peric_usi_i2c",
> > +            CLK_CON_GAT_BLK_PERIC_UID_I3C00_OIS_IPCLKPORT_I_SCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_RSTNSYNC_CLK_PERIC_USI_I2C_IPCLKPORT_CLK,
> > +            "gout_peric_rstnsync_clk_peric_usi_i2c_ipclkport_clk",
> > +            "dout_clkcmu_peric_usi_i2c",
> > +            CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_CLK_PERIC_USI_I2C_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_RSTNSYNC_SR_CLK_PERIC_USI_I2C_IPCLKPORT_CLK,
> > +            "gout_peric_rstnsync_sr_clk_peric_usi_i2c_ipclkport_clk",
> > +            "dout_clkcmu_peric_usi_i2c",
> > +            CLK_CON_GAT_BLK_PERIC_UID_RSTNSYNC_SR_CLK_PERIC_USI_I2C_IPCLKPORT_CLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI00_I2C_IPCLKPORT_IPCLK,
> > +            "gout_peric_usi00_i2c_ipclkport_ipclk",
> > +            "dout_clkcmu_peric_usi_i2c",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI00_I2C_IPCLKPORT_IPCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI01_I2C_IPCLKPORT_IPCLK,
> > +            "gout_peric_usi01_i2c_ipclkport_ipclk",
> > +            "dout_clkcmu_peric_usi_i2c",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI01_I2C_IPCLKPORT_IPCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI02_I2C_IPCLKPORT_IPCLK,
> > +            "gout_peric_usi02_i2c_ipclkport_ipclk",
> > +            "dout_clkcmu_peric_usi_i2c",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI02_I2C_IPCLKPORT_IPCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI03_I2C_IPCLKPORT_IPCLK,
> > +            "gout_peric_usi03_i2c_ipclkport_ipclk",
> > +            "dout_clkcmu_peric_usi_i2c",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI03_I2C_IPCLKPORT_IPCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI04_I2C_IPCLKPORT_IPCLK,
> > +            "gout_peric_usi04_i2c_ipclkport_ipclk",
> > +            "dout_clkcmu_peric_usi_i2c",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI04_I2C_IPCLKPORT_IPCLK,
> > +            21, 0, 0),
> > +       GATE(CLK_GOUT_PERIC_USI05_I2C_IPCLKPORT_IPCLK,
> > +            "gout_peric_usi05_i2c_ipclkport_ipclk",
> > +            "dout_clkcmu_peric_usi_i2c",
> > +            CLK_CON_GAT_BLK_PERIC_UID_USI05_I2C_IPCLKPORT_IPCLK,
> > +            21, 0, 0),
> > +};
> > +
> > +static const unsigned long dcrg_memclk_sysreg[] __initconst = {
> > +       EXYNOS8855_DRCG_EN_OFFSET,
> > +       EXYNOS8855_MEMCLK_OFFSET,
> > +};
> > +
> > +static const struct samsung_cmu_info peric_cmu_info __initconst = {
> > +       .mux_clks               = peric_mux_clks,
> > +       .nr_mux_clks            = ARRAY_SIZE(peric_mux_clks),
> > +       .div_clks               = peric_div_clks,
> > +       .nr_div_clks            = ARRAY_SIZE(peric_div_clks),
> > +       .gate_clks              = peric_gate_clks,
> > +       .nr_gate_clks           = ARRAY_SIZE(peric_gate_clks),
> > +       .nr_clk_ids             = CLKS_NR_PERIC,
> > +       .clk_regs               = peric_clk_regs,
> > +       .nr_clk_regs            = ARRAY_SIZE(peric_clk_regs),
> > +       .sysreg_clk_regs        = dcrg_memclk_sysreg,
> > +       .nr_sysreg_clk_regs     = ARRAY_SIZE(dcrg_memclk_sysreg),
> > +       .clk_name               = "bus",
> > +       .auto_clock_gate        = true,
> > +       .gate_dbg_offset        = EXYNOS8855_PERIC_GATE_DBG_OFFSET,
> > +       .option_offset          = CLK_PERIC_CONTROLLER_OPTION0,
> > +       .drcg_offset            = EXYNOS8855_DRCG_EN_OFFSET,
> > +       .memclk_offset          = EXYNOS8855_MEMCLK_OFFSET,
> > +};
> > +
> >  static int __init exynos8855_cmu_probe(struct platform_device *pdev)
> >  {
> >         const struct samsung_cmu_info *info;
> > @@ -1452,6 +2168,9 @@ static int __init exynos8855_cmu_probe(struct platform_device *pdev)
> >
> >  static const struct of_device_id exynos8855_cmu_of_match[] = {
> >         {
> > +               .compatible = "samsung,exynos8855-cmu-peric",
> > +               .data = &peric_cmu_info
> > +       }, {
> >                 .compatible = "samsung,exynos8855-cmu-top",
> >                 .data = &top_cmu_info,
> >         },
> > --
> > 2.34.1
> >
> >
