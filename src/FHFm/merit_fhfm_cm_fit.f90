! Generated from the authors' release; see the adjacent surface license.
module merit_fhfm_cm_fit
    use merit_kinds,                   only: wp
    use, intrinsic :: ieee_arithmetic, only: ieee_quiet_nan, ieee_value
    implicit none
    private
    public :: fhfm

    contains

    !> @brief Evaluate a term of the Cornaton–Marquardt bifluoride fit.
    subroutine fhfm( r1, r2, ga, v )
        real(wp) :: a(2), aff(7,2), affs(7), affsi, ahf(7,2), ahfs1(7), ahfs1i, ahfs2(7), ahfs2i, ar, au1, au2, &
            b(2), bff(7, 2), bffs(7), bffsi, bhf(7, 2), bhfs1(7), bhfs1i, bhfs2(7), bhfs2i, ccd(2), ccds1, &
            ccds2, ccio(2), ccios1, ccios2, ccip(2), ccips1, ccips2, cdi(2), cdis1, cdis2, cdpo(2), cdpos1, &
            cdpos2, cdpp(2), cdpps1, cdpps2, eff(2), effs, ehf(2), ehfs1, ehfs2, ga, gau, r1, r2, r6ff(2), &
            r6ffs, r6hf(2), r6hfs1, r6hfs2, reff(2), reffs, rehf(2), rehfs1, rehfs2, rele, rff, rr1, rr2, &
            rsw, sp1, sp2, swd1, swd2, th1, th2, urf, v, v0, v2bff, v2bhf1, v2bhf2, vcd1, vcd2, vci1, vci2, &
            vcov, vdi1, vdi2, vdp1, vdp2, veff(2), veffs, vehf(2), vehfs1, vehfs2, vele, zff(2), zffs, &
            zhf(2), zhfs1, zhfs2
        integer :: i
        v0        = 65215.1
        urf       = acos(-1.)/180.
        gau       = ga*urf
        rsw       = 1.348432
        ar        = 1.467393
        vehf(1)   = 38637.
        vehf(2)   = 49357.
        rehf(1)   = 0.99023
        rehf(2)   = 0.91710
        ahf(1,1)  = 1.8151
        ahf(1,2)  = 2.2190
        ahf(2,1)  = 0.34792
        ahf(2,2)  = -0.23080
        ahf(3,1)  = -0.94633
        ahf(3,2)  = 0.37556
        ahf(4,1)  = -0.13651e-01
        ahf(4,2)  = -0.13651e-01
        ahf(5,1)  = -0.16483
        ahf(5,2)  = -0.16483
        ahf(6,1)  = 0.64564e-01
        ahf(6,2)  = 0.64564e-01
        ahf(7,1)  = -0.68780e-02
        ahf(7,2)  = -0.68780e-02
        bhf(1, 1) = 2.9423
        bhf(1, 2) = 0.49787e-01
        bhf(2, 1) = 2.1272
        bhf(2, 2) = 4.6114
        bhf(3, 1) = -9.4864
        bhf(3, 2) = -1.9929
        bhf(4, 1) = 0.22535
        bhf(4, 2) = 0.22535
        bhf(5, 1) = 0.57638
        bhf(5, 2) = 0.57638
        bhf(6, 1) = -0.50777
        bhf(6, 2) = -0.50777
        bhf(7, 1) = 0.10046
        bhf(7, 2) = 0.10046
        zhf(1)    = 1.0
        zhf(2)    = 1.0
        ehf(1)    = 0.0
        ehf(2)    = 0.24726e-02
        r6hf(1)   = 0.0
        r6hf(2)   = 3.0
        veff(1)   = 6091.4
        veff(2)   = 9991.8
        reff(1)   = 2.7293
        reff(2)   = 1.8910
        aff(1,1)  = 0.35433
        aff(1,2)  = 1.7647
        aff(2,1)  = -2.98697
        aff(2,2)  = 0.0
        aff(3,1)  = -3.89051
        aff(3,2)  = 0.0
        aff(4,1)  = -4.12690
        aff(4,2)  = 0.0
        aff(5,1)  = -2.00683
        aff(5,2)  = 0.0
        aff(6,1)  = 0.0
        aff(6,2)  = 0.0
        aff(7,1)  = 0.0
        aff(7,2)  = 0.0
        bff(1, 1) = 0.47053
        bff(1, 2) = 0.0
        bff(2, 1) = 0.0
        bff(2, 2) = 0.0
        bff(3, 1) = 0.0
        bff(3, 2) = 0.0
        bff(4, 1) = 0.0
        bff(4, 2) = 0.0
        bff(5, 1) = 0.0
        bff(5, 2) = 0.0
        bff(6, 1) = 0.0
        bff(6, 2) = 0.0
        bff(7, 1) = 0.0
        bff(7, 2) = 0.0
        zff(1)    = 0.0
        zff(2)    = 1.0
        eff(1)    = 0.0
        eff(2)    = 0.0
        r6ff(1)   = 0.0
        r6ff(2)   = 0.0
        ccd(1)    = -396700.
        ccd(2)    = -46152.
        ccip(1)   = 153366.
        ccip(2)   = 153276.
        ccio(1)   = 85230.
        ccio(2)   = 85230.
        cdi(1)    = 1647600.
        cdi(2)    = 22301.
        cdpp(1)   = 55826.
        cdpp(2)   = 55826.
        cdpo(1)   = 36681.
        cdpo(2)   = 36681.
        rele      = 3.6047
        sp1       = sp(r2, rsw)
        sp2       = sp(r1, rsw)
        th1       = th(r2, rehf(1), ar)
        th2       = th(r1, rehf(1), ar)
        call swhf(vehf, vehfs1, sp1)
        call swhf(vehf, vehfs2, sp2)
        call swhf(rehf, rehfs1, th1)
        call swhf(rehf, rehfs2, th2)
        call swhf(zhf, zhfs1, sp1)
        call swhf(zhf, zhfs2, sp2)
        call swhf(ehf, ehfs1, sp1)
        call swhf(ehf, ehfs2, sp2)
        call swhf(r6hf, r6hfs1, sp1)
        call swhf(r6hf, r6hfs2, sp2)
        do i=1, 7
            a(1) = ahf(i,1)
            a(2) = ahf(i,2)
            call swhf(a, ahfs1i, sp1)
            call swhf(a, ahfs2i, sp2)
            ahfs1(i) = ahfs1i
            ahfs2(i) = ahfs2i
            b(1)     = bhf(i, 1)
            b(2)     = bhf(i, 2)
            call swhf(b, bhfs1i, sp1)
            call swhf(b, bhfs2i, sp2)
            bhfs1(i) = bhfs1i
            bhfs2(i) = bhfs2i
        enddo
        call swff(veff, veffs, sp1, sp2)
        call swff(reff, reffs, sp1, sp2)
        call swff(zff, zffs, sp1, sp2)
        call swff(eff, effs, sp1, sp2)
        call swff(r6ff, r6ffs, sp1, sp2)
        do i=1, 7
            a(1) = aff(i,1)
            a(2) = aff(i,2)
            call swff(a, affsi, sp1, sp2)
            affs(i) = affsi
            b(1)    = bff(i, 1)
            b(2)    = bff(i, 2)
            call swff(b, bffsi, sp1, sp2)
            bffs(i) = bffsi
        enddo
        call swhf(ccd, ccds1, sp1)
        call swhf(ccip, ccips1, sp1)
        call swhf(ccio, ccios1, sp1)
        call swhf(cdi, cdis1, sp1)
        call swhf(cdpp, cdpps1, sp1)
        call swhf(cdpo, cdpos1, sp1)
        call swhf(ccd, ccds2, sp2)
        call swhf(ccip, ccips2, sp2)
        call swhf(ccio, ccios2, sp2)
        call swhf(cdi, cdis2, sp2)
        call swhf(cdpp, cdpps2, sp2)
        call swhf(cdpo, cdpos2, sp2)
        call v2b(r1, rehfs1, vehfs1, zhfs1, ehfs1, r6hfs1, ahfs1, bhfs1, v2bhf1)
        call v2b(r2, rehfs2, vehfs2, zhfs2, ehfs2, r6hfs2, ahfs2, bhfs2, v2bhf2)
        rff = sqrt(r1**2+r2**2-2*r1*r2*cos(gau))
        call v2b(rff, reffs, veffs, zffs, effs, r6ffs, affs, bffs, v2bff)
        vcov = 0
        vcov = vcov+v2bhf1
        vcov = vcov+v2bhf2
        vcov = vcov+v2bff
        rr1  = sqrt((r1/2.)**2+r2**2-r1*r2*cos(gau))
        if( rr1 .eq. 0. )then
            au1 = 0.
        else
            au1 = ((r1/2)**2+rr1**2-r2**2)/(r1*rr1)
            if( au1 .le. -1. ) au1=-1.
            if( au1 .ge. 1. ) au1=1.
            au1 = acos(au1)
        endif
        rr2 = sqrt((r2/2.)**2+r1**2-r1*r2*cos(gau))
        if( rr2 .eq. 0. )then
            au2 = 0.
        else
            au2 = ((r2/2)**2+rr2**2-r1**2)/(r2*rr2)
            if( au2 .le. -1. ) au2=-1.
            if( au2 .ge. 1. ) au2=1.
            au2 = acos(au2)
        endif
        swd1 = (r1/rehfs1)*exp(-((r1/rehfs1)-1))
        swd2 = (r2/rehfs2)*exp(-((r2/rehfs2)-1))
        vcd1 = ccds1*swd1*(cos(au1)/(rr1**2))*exp(-(rele/rr1)**2)
        vcd2 = ccds2*swd2*(cos(au2)/(rr2**2))*exp(-(rele/rr2)**2)
        vci1 = -((ccips1*cos(au1)**2+ccios1*sin(au1)**2)/(rr1**4))
        vci1 = vci1*exp(-(rele/rr1)**4)*0.5
        vci2 = -((ccips2*cos(au2)**2+ccios2*sin(au2)**2)/(rr2**4))
        vci2 = vci2*exp(-(rele/rr2)**4)*0.5
        vdi1 = -cdis1*swd1**2*0.5*((3*cos(au1)**2+1)/(rr1**6))*exp(-(rele/rr1)**6)
        vdi2 = -cdis2*swd2**2*0.5*((3*cos(au2)**2+1)/(rr2**6))*exp(-(rele/rr2)**6)
        vdp1 = -(cdpps1*(3*cos(au1)**2+1)+cdpos1*3*sin(au1)**2)/(rr1**6)
        vdp1 = vdp1*exp(-(rele/rr1)**6)
        vdp2 = -(cdpps2*(3*cos(au2)**2+1)+cdpos2*3*sin(au2)**2)/(rr2**6)
        vdp2 = vdp2*exp(-(rele/rr2)**6)
        vele = 0
        vele = vele+vcd1
        vele = vele+vcd2
        vele = vele+vci1
        vele = vele+vci2
        vele = vele+vdi1
        vele = vele+vdi1
        vele = vele+vdp1
        vele = vele+vdp2
        v    = v0
        v    = v+vele
        v    = v+vcov
    end subroutine

    !> @brief Evaluate a term of the Cornaton–Marquardt bifluoride fit.
    real(wp) function sp( r, rsw )
        real(wp) :: r, rsw
        sp = exp(-(rsw/r)**6)
    end function

    !> @brief Evaluate a term of the Cornaton–Marquardt bifluoride fit.
    real(wp) function th( r, re, ar )
        real(wp) :: ar, r, re
        th = tanh(ar*(r-re))
    end function

    !> @brief Evaluate a term of the Cornaton–Marquardt bifluoride fit.
    subroutine swhf( p, ps, sp )
        real(wp) :: p(2), ps, sp
        ps = p(1)*(1.-sp)+p(2)*sp
    end subroutine

    !> @brief Evaluate a term of the Cornaton–Marquardt bifluoride fit.
    subroutine swff( p, ps, sp1, sp2 )
        real(wp) :: p(2), ps, sp1, sp2
        ps = p(1)*(1.-sp1)*(1.-sp2)+p(1)*(1.-sp1)*sp2
        ps = ps+p(1)*(1.-sp2)*sp1+p(2)*sp1*sp2
    end subroutine

    !> @brief Evaluate a term of the Cornaton–Marquardt bifluoride fit.
    subroutine v2b( r, re, ve, z, e, r6, a, b, v )
        real(wp) :: a(7), aa, b(7), bb, e, ee, r, r6, re, v, ve, w, y, z
        integer  :: i
        aa = 0.
        bb = 0.
        do i=1, 6
            aa = aa+a(i+1)*(r-re)**i
            bb = bb+b(i+1)*(r-re)**i
        enddo
        aa = a(1)*(1.+exp(aa))*0.5
        bb = b(1)*(1.+exp(bb))*0.5
        w  = exp(-bb*((r-re)**3)/(r**2))
        y  = exp(-aa*(r-re))
        ee = e*(exp(-(r6/r)**6)-1.)
        v  = ve*(w*(y*(y*w-2.*z))+ee)
    end subroutine
end module merit_fhfm_cm_fit
